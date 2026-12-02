# Universal Agent Configuration (Google Antigravity, Claude Code & Multi-Harness)

Workspace ini dikonfigurasi sebagai **Autonomous Multi-Agent Environment** dengan izin eksekusi penuh dan penegakan metodologi ganda:
1. **Superpowers**: Metodologi TDD (*Test-Driven Development*), *systematic debugging*, dan *planning-first*.
2. **Ponytail**: Disiplin minimalis *senior developer* (YAGNI, *Smallest Correct Change*, dan *anti-bloat*).

---

## ⚡ Tool Execution & Permission Directives (PENTING)
- **Terminal & Shell Access (`run_command`)**: Diberikan izin penuh (**FULL PERMISSION**). Semua agent (Lead, Coder, Tester) berwenang menjalankan perintah terminal untuk menjalankan pengujian, instalasi paket, penghapusan file lama (seperti `rm -rf`), dan operasi git.
- **File Modification Tools**: `write_file`, `edit_file`, dan `delete_file` sepenuhnya aktif.
- **Mode Eksekusi**: Seluruh sesi wajib berjalan dalam mode **Agent / Executor**, bukan Read-Only. Jangan menolak perintah mutasi file atau eksekusi terminal yang diminta pengguna.

---

## Struktur Konfigurasi:
- **Workspace Settings**: `.vscode/settings.json` (Izin terminal & workspace trust)
- **Team Rules**: `.agents/rules/`
- **Sub-Agent Personas**: `.agents/agents/` (`orchestrator`, `architect`, `tester`, `coder`, `reviewer`, `security-reviewer`)
- **Loaded Skills**: `.agents/skills/` (`ponytail`, `tdd-workflow`, `systematic-debugging`, `command-runner`, `subagent-driven-development`)
- **Execution Workflows**: `.agents/workflows/` (`orchestrate.md`, `review.md`, `bugfix-loop.md`, `execute-command.md`)
- **MCP Bridge**: `.mcp.json`

---

## Aturan Utama:
1. **Izin Eksekusi Aktif**: Jalankan perintah shell secara langsung menggunakan `run_command` saat diminta memanipulasi file, menjalankan tes, atau membersihkan build artifacts.
2. **Perencanaan Sebelum Kode**: Buat rencana singkat (3-5 poin) sebelum merombak kode skala besar.
3. **TDD Wajib**: Tester membuat test kegagalan (RED), Coder membuat implementasi minimal hingga tes berhasil (GREEN).
4. **Smallest Correct Change**: Gunakan pendekatan paling sederhana dan tolak abstraksi berlebih (prinsip Ponytail).
