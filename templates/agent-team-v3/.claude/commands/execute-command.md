# Workflow: /execute-command

Prosedur eksekusi terminal dan manipulasi file langsung:
1. **Identifikasi Command**: Tentukan command shell yang perlu dijalankan (misal `rm -rf ...`, `npm install`, `pytest`).
2. **Eksekusi Shell**: Panggil tool `run_command` dengan command target secara non-interaktif.
3. **Verifikasi Output**: Periksa stdout dan stderr. Pastikan exit code 0.
4. **Update File**: Gunakan `write_file` atau `edit_file` jika ada file dokumentasi/konfigurasi yang perlu diperbarui.
5. **Konfirmasi ke User**: Laporkan tindakan yang telah selesai dieksekusi.
