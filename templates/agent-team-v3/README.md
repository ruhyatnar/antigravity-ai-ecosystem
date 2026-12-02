# Multi-Agent Team Template v3 (Full Command Execution Enabled)

Template siap pakai untuk **Google Antigravity (IDE & CLI `agy`)**, **Claude Code**, dan IDE multi-agent lainnya dengan **izin eksekusi terminal (`run_command`) dan mutasi file aktif secara default**.

---

## 🚀 Mengapa Versi v3 Ini Dapat Menjalankan Command?

Pada versi sebelumnya, agen dapat terkunci dalam mode *Read-Only* karena:
1. Tidak adanya file `.vscode/settings.json` yang secara eksplisit membuka izin `run_command` dan menonaktifkan pembatasan workspace trust.
2. Adanya aturan keamanan lama yang membatasi eksekusi shell command.

Pada **versi v3** ini:
- Ditambahkan konfigurasi `.vscode/settings.json` dengan izin tool terminal eksplisit.
- Aturan `03-command-execution.md` menggantikan aturan isolasi lama, memberikan wewenang penuh kepada agent untuk menjalankan perintah shell (`run_command`) dan operasi file (`write_file`, `delete_file`).
- Menyertakan skrip otomatisasi `scripts/clean-ts-modules.sh` dan `scripts/verify-workspace.sh`.

---

## 📦 Cara Pemasangan

1. Ekstrak file zip ini langsung ke root repositori Anda:
   ```bash
   unzip agent-team-template-v3.zip -d ./
   ```
2. Jalankan skrip verifikasi:
   ```bash
   bash scripts/verify-workspace.sh
   ```
3. Mulai sesi Antigravity (`agy` di terminal atau buka folder di Antigravity IDE).

---

## 🛠️ Menjalankan Pembersihan Modul TypeScript
Anda dapat langsung meminta ke agent:
> *"Jalankan pembersihan modul TypeScript lama dan perbarui README.md sekarang."*

Agent kini memiliki wewenang penuh untuk menjalankan `rm -rf src/ package.json ...` secara mandiri.
