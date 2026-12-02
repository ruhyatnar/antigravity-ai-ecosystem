#!/usr/bin/env bash
set -euo pipefail

# Single idempotent installer & deduplication verifier (global + per-workspace).
# Usage:
#   ./install.sh                       # Install global (~/.gemini/config) + verify
#   ./install.sh --workspace <dir>     # Sync template to workspace (dedup .claude) + verify
#   ./install.sh --verify [dir]        # Verify global (and optional workspace) without writing

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="$HOME/.gemini/config"
TEMPLATE_DIR="$REPO_DIR/templates/agent-team-v3"
MODE="global"
WORKSPACE=""

case "${1:-}" in
  --workspace) MODE="workspace"; WORKSPACE="${2:?Usage: $0 --workspace <dir>}" ;;
  --verify)    MODE="verify";    WORKSPACE="${2:-}" ;;
  "")          MODE="global" ;;
  *)           echo "Usage: $0 [--workspace <dir> | --verify [dir]]" >&2; exit 2 ;;
esac

sync_dir() {
  # Clean copy preserving symlinks so removed/deduplicated files never linger.
  local src="$1" dst="$2"
  rm -rf "$dst"
  mkdir -p "$(dirname "$dst")"
  cp -a "$src" "$dst"
}

dedup_claude_links() {
  local root="$1"
  mkdir -p "$root/.claude"
  local pair src link
  for pair in "agents:../.agents/agents" "rules:../.agents/rules" "commands:../.agents/workflows"; do
    src="${pair%%:*}"; link="${pair#*:}"
    rm -rf "$root/.claude/$src"
    ln -s "$link" "$root/.claude/$src"
  done
}

verify_global() {
  echo "=== Verifying Global ($TARGET_DIR) ==="
  local errs=0
  for f in config.json mcp_config.json; do
    if python3 -m json.tool "$TARGET_DIR/$f" > /dev/null 2>&1; then
      echo "  [OK] $f"
    else
      echo "  [FAIL] $f missing or invalid JSON"; errs=$((errs + 1))
    fi
  done

  local repo_cnt glob_cnt
  repo_cnt="$(ls -1 "$REPO_DIR/skills" | wc -l)"
  glob_cnt="$(ls -1 "$TARGET_DIR/skills" 2>/dev/null | wc -l)"
  if [ "$repo_cnt" -eq "$glob_cnt" ]; then
    echo "  [OK] skills ($glob_cnt synced, no stale duplicates)"
  else
    echo "  [FAIL] skills count mismatch (repo=$repo_cnt, global=$glob_cnt)"; errs=$((errs + 1))
  fi

  for sub in agents rules commands; do
    if [ -L "$TARGET_DIR/templates/agent-team-v3/.claude/$sub" ]; then
      echo "  [OK] template .claude/$sub -> symlink"
    else
      echo "  [FAIL] template .claude/$sub is duplicate/missing"; errs=$((errs + 1))
    fi
  done
  return "$errs"
}

verify_workspace() {
  local ws="$1" errs=0
  echo "=== Verifying Workspace ($ws) ==="
  for f in AGENTS.md CLAUDE.md .mcp.json .vscode/settings.json; do
    if [ -f "$ws/$f" ]; then echo "  [OK] $f"; else echo "  [FAIL] missing $f"; errs=$((errs + 1)); fi
  done
  for sub in agents rules commands; do
    if [ -L "$ws/.claude/$sub" ]; then
      echo "  [OK] .claude/$sub -> $(readlink "$ws/.claude/$sub")"
    else
      echo "  [FAIL] .claude/$sub is duplicate directory or missing"; errs=$((errs + 1))
    fi
  done
  # Flag local skills that duplicate global ~/.gemini/config/skills
  for sdir in "$ws/.agents/skills" "$ws/.claude/skills"; do
    [ -d "$sdir" ] || continue
    for s in "$sdir"/*; do
      [ -e "$s" ] || continue
      local name; name="$(basename "$s")"
      if [ -d "$TARGET_DIR/skills/$name" ]; then
        echo "  [DUP] $s duplicates global skill $TARGET_DIR/skills/$name"
        errs=$((errs + 1))
      fi
    done
  done
  return "$errs"
}

install_global() {
  echo "=== Installing Antigravity AI Ecosystem (Global) ==="
  mkdir -p "$TARGET_DIR" "$HOME/.local/bin" "$HOME/.npm-global/lib" "$HOME/.npm-global/bin"
  [ -f "$TARGET_DIR/config.json" ] && echo "Preserving existing $TARGET_DIR/config.json" || cp "$REPO_DIR/config.json" "$TARGET_DIR/config.json"
  [ -f "$TARGET_DIR/mcp_config.json" ] && echo "Preserving existing $TARGET_DIR/mcp_config.json" || cp "$REPO_DIR/mcp_config.json" "$TARGET_DIR/mcp_config.json"
  sync_dir "$REPO_DIR/skills" "$TARGET_DIR/skills"
  sync_dir "$REPO_DIR/templates" "$TARGET_DIR/templates"

  if ! command -v uv >/dev/null 2>&1; then
    curl -fsSL https://astral.sh/uv/install.sh | bash
    export PATH="$HOME/.local/bin:$PATH"
  fi
  if ! command -v graphify >/dev/null 2>&1; then
    uv tool install "graphifyy[mcp]"
  fi
  if ! command -v codegraph >/dev/null 2>&1; then
    curl -fsSL https://raw.githubusercontent.com/colbymchenry/codegraph/main/install.sh | sh
    export PATH="$HOME/.local/bin:$PATH"
  fi
  codegraph install --target antigravity --location global --yes
}

install_workspace() {
  local ws="$1"
  echo "=== Installing Template to Workspace ($ws) ==="
  mkdir -p "$ws/.vscode" "$ws/scripts"
  sync_dir "$TEMPLATE_DIR/.agents" "$ws/.agents"
  dedup_claude_links "$ws"
  cp "$TEMPLATE_DIR/AGENTS.md" "$TEMPLATE_DIR/CLAUDE.md" "$TEMPLATE_DIR/.mcp.json" "$ws/"
  cp "$TEMPLATE_DIR/.vscode/settings.json" "$ws/.vscode/settings.json"
  cp "$TEMPLATE_DIR/scripts/verify-workspace.sh" "$ws/scripts/verify-workspace.sh"
  chmod +x "$ws/scripts/verify-workspace.sh"
}

case "$MODE" in
  global)
    install_global
    verify_global
    ;;
  workspace)
    install_workspace "$WORKSPACE"
    verify_workspace "$WORKSPACE"
    ;;
  verify)
    verify_global
    [ -n "$WORKSPACE" ] && verify_workspace "$WORKSPACE"
    ;;
esac

echo "=== Done ==="
