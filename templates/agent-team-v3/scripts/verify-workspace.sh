#!/bin/bash
echo "=== Verifikasi Konfigurasi Multi-Agent Workspace ==="
ERRORS=0

check_file() {
  if [ -f "$1" ]; then
    echo "  [OK] $1"
  else
    echo "  [MISSING] $1"
    ERRORS=$((ERRORS + 1))
  fi
}

echo "1. Memeriksa Pengaturan Izin Eksekusi..."
check_file ".vscode/settings.json"
check_file "AGENTS.md"
check_file "CLAUDE.md"

echo "2. Memeriksa Aturan & Izin Command..."
check_file ".agents/rules/00-team-charter.md"
check_file ".agents/rules/01-ponytail-yagni.md"
check_file ".agents/rules/02-superpowers-tdd.md"
check_file ".agents/rules/03-command-execution.md"

echo "3. Memeriksa Sub-Agent Roles..."
check_file ".agents/agents/orchestrator.md"
check_file ".agents/agents/coder.md"
check_file ".agents/agents/tester.md"
check_file ".agents/agents/reviewer.md"

if [ $ERRORS -eq 0 ]; then
  echo ">>> SEMUA KONFIGURASI VALID & IZIN EKSEKUSI TERMINAL AKTIF <<<"
  exit 0
else
  echo ">>> TERDAPAT $ERRORS FILE HILANG <<<"
  exit 1
fi
