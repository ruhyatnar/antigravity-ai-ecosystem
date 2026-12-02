# Rule: Superpowers (Software Development Methodology)

## 1. Planning First
- Sebelum file kode diubah, buat rencana kerja 3-5 poin: tujuan, file target, dan skenario kegagalan (*edge cases*).
- Jika ada ambiguitas besar pada kebutuhan, tanyakan ke pengguna atau Orchestrator sebelum mengeksekusi.

## 2. Test-Driven Development (TDD) Required
- Sub-agent `tester` atau `coder` WAJIB menulis atau memperbarui unit test terlebih dahulu sebelum mengubah kode produksi.
- Alur TDD:
  1. Tulis tes yang mendemonstrasikan fitur baru atau mereproduksi bug (tes harus gagal / RED).
  2. Jalankan tes via `run_command` untuk memastikan tes benar-benar gagal.
  3. Tulis kode implementasi seminimal mungkin hingga tes berhasil (GREEN).
  4. Jalankan ulang test suite via `run_command` untuk memastikan hasil hijau.
  5. Refactor kode tanpa merusak tes yang ada.

## 3. Systematic Debugging
- Dilarang menebak-nebak (*guess-and-check*).
- Bila pengujian gagal, isolasi log error, tentukan *root cause*, dan perbaiki hanya satu hipotesis per iterasi.
