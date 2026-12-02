# Workflow: /orchestrate

Alur orkestrasi fitur baru atau perubahan besar:
1. **Planning (Superpowers)**: Lead membuat rencana kerja 3-5 poin.
2. **Red Test (Tester)**: Buat test baru dan jalankan via `run_command` untuk konfirmasi gagal.
3. **Minimal Code (Coder)**: Buat implementasi paling ringkas (Ponytail) dan verifikasi via `run_command` hingga test hijau.
4. **Audit (Reviewer)**: Jalankan `git diff` via `run_command` dan laporkan hasil ringkas ke pengguna.
