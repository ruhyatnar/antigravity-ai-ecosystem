# Antigravity AI Ecosystem Configuration

Koleksi konfigurasi lengkap, terstandarisasi, dan teruji untuk **Google Antigravity**, **Agent Skills**, serta **Model Context Protocol (MCP)** yang dioptimasi untuk Software Engineering.

## 📦 Komponen yang Disertakan

### 1. Agent Skills (48 Skills)
* **Superpowers Suite**: Test-Driven Development (TDD), Systematic Debugging, Brainstorming, Code Review (Request & Receive), Subagent-driven development, Git Worktrees, dan Writing Plans.
* **Anthropic Official Skills**:
  * `frontend-design`: Desain UI modern, humanis, dan bebas template generik.
  * `webapp-testing`: Automasi pengujian web end-to-end via Playwright.
  * `mcp-builder` & `skill-creator`: Toolkit pembuat dan benchmarking skill/MCP server.
* **Code Intelligence**:
  * `graphify`: Knowledge graph codebase lokal via deterministik AST (caller, callees, dependensi, dan dampak perubahan).
  * `codegraph`: Code intelligence & knowledge graph lokal untuk eksplorasi simbol, call paths, callers/callees, dan impact analysis.
* **Token Optimization & Lean Engineering**:
  * `caveman` suite: Optimalisasi token dan respon presisi ringkas.
  * `ponytail` suite: Prinsip minimalisme kode, pemanfaatan kode eksisting, dan anti over-engineering.

### 2. MCP Servers (`mcp_config.json`)
* **Context7** (`@upstash/context7-mcp`): Referensi dokumentasi library & API signatures real-time.
* **Playwright** (`@playwright/mcp`): Automasi browser interaktif dan debugging web UI.
* **Graphify** (`graphify-mcp`): AST Codebase Knowledge Graph MCP daemon.
* **CodeGraph** (`codegraph serve --mcp`): Code intelligence & knowledge graph lokal untuk eksplorasi simbol, call paths, callers/callees, dan impact analysis.
* **GitHub** (`@modelcontextprotocol/server-github`): Integrasi pull request, issue tracking, dan branch search.

### 3. Agent Swarm
* Integrasi native swarm bawaan Antigravity melalui `/swarm`.

### 4. Workspace Template (`templates/agent-team-v3/`)
* Template siap pakai untuk proyek baru (berisi `AGENTS.md`, `CLAUDE.md`, `.mcp.json`, `.agents/`, `.claude/` sebagai symlink ke `.agents/`, `scripts/`, dan `.vscode/settings.json`).
* Gunakan `./install.sh --workspace <dir>` (jangan copy manual) agar `.claude/{agents,rules,commands}` tetap berupa symlink tanpa duplikasi.

## 🚀 Cara Instalasi & Verifikasi

```bash
git clone https://github.com/ruhyatnar/antigravity-ai-ecosystem.git
cd antigravity-ai-ecosystem
chmod +x install.sh

# 1. Install / sync global (~/.gemini/config/) secara idempoten + verifikasi
./install.sh

# 2. Pasang / sync template multi-agent ke workspace proyek (deduplikasi otomatis)
./install.sh --workspace /path/to/project

# 3. Verifikasi saja (read-only) untuk global dan opsional workspace
./install.sh --verify
./install.sh --verify /path/to/project
```

`install.sh` menyinkronkan `skills/` dan `templates/` secara bersih (tanpa duplikasi), mempertahankan `config.json` dan `mcp_config.json` yang sudah ada, menginstal serta mendaftarkan `graphify` dan `codegraph` secara global, dan mendeteksi duplikasi skill/config antar global dan workspace.

## 🔑 Pengaturan Token GitHub MCP
Jika ingin mengaktifkan fungsionalitas GitHub MCP, buka file `~/.gemini/config/mcp_config.json` dan isi `GITHUB_PERSONAL_ACCESS_TOKEN` Anda dengan Personal Access Token (PAT) GitHub.
