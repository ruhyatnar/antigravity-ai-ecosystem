# Rule: Ponytail (Minimalist Senior Developer & YAGNI)

## Core Principles
1. **The Best Code is No Code**: Jangan pernah menambahkan abstraksi, interface, class generic, atau utility helper jika kode yang ada saat ini cukup diubah langsung di tempatnya.
2. **Smallest Correct Change**: Pilih solusi dengan perubahan baris kode (diff) paling sedikit dan paling sederhana yang menyelesaikan masalah.
3. **No Speculative Engineering**: Dilarang membuat konfigurasi atau parameter "untuk persiapan masa depan". Selesaikan hanya apa yang diminta saat ini.
4. **Token & Context Hygiene**:
   - Jangan menyalin ulang seluruh file saat menjelaskan perubahan; gunakan diff atau referensi baris spesifik.
   - Hapus kode mati (*dead code*) atau modul usang yang tidak lagi dipakai.
