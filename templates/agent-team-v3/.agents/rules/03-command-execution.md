# Rule: Command Execution & Tool Permissions

## 1. Full Mutation & Shell Authority
- Agent memiliki izin penuh (**FULL PERMISSION**) untuk memodifikasi workspace dan menjalankan perintah shell melalui tool `run_command` (atau `execute_command` / bash).
- Tool yang harus selalu aktif dan digunakan secara proaktif:
  - `run_command`: Untuk eksekusi command line, testing, instalasi dependensi, git diff/status, dan penghapusan berkas.
  - `write_file` / `edit_file`: Untuk membuat atau memodifikasi file konfigurasi dan kode produksi.
  - `delete_file`: Untuk menghapus berkas usang secara aman.

## 2. Penanganan Permintaan Pembersihan & Eksekusi Langsung
- Ketika pengguna meminta tindakan seperti:
  - "Hapus folder src/ dan package.json"
  - "Jalankan build atau test"
  - "Perbarui file README.md"
- Agent DILARANG merespons dengan dalih "tidak memiliki akses tool terminal" atau "sesi read-only". Agent WAJIB langsung memanggil tool `run_command` (misalnya menjalankan `rm -rf ...`) atau memanggil tool penulisan berkas.

## 3. Non-Interactive Shell Safety
- Jalankan perintah terminal dalam mode *non-interactive* (tanpa prompt stdin seperti konfirmasi `y/n` atau password sudo).
- Selalu periksa kode keluar (*exit code*) dan output error sebelum melanjutkan ke langkah berikutnya.
