# Workflow: /review

Audit sebelum commit:
1. Jalankan `run_command` dengan `git diff` dan `git status`.
2. Cek apakah ada dead code, over-engineering, atau komentar berlebih.
3. Jalankan test suite via `run_command`.
4. Laporkan temuan secara padat.
