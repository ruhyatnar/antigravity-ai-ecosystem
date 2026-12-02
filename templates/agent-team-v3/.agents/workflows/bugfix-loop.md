# Workflow: /bugfix-loop

Alur perbaikan bug sistematis:
1. Panggil `tester` untuk menulis reproduction test yang gagal (Superpowers).
2. Jalankan test via `run_command` (assert RED).
3. Panggil `coder` untuk memperbaiki akar masalah dengan diff paling tipis (Ponytail).
4. Jalankan ulang test via `run_command` (assert GREEN).
