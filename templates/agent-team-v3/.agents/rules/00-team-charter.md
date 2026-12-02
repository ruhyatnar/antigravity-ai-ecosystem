# Team Charter & Multi-Agent Architecture

## 1. Operating Model & Hierarchy
- **Orchestrator / Lead Agent (Antigravity Main Agent / Claude Lead)**:
  - Menerima instruksi pengguna, memetakan cakupan tugas, dan menyusun rencana kerja terstruktur.
  - Memiliki izin eksekusi penuh (`run_command`, `write_file`, `delete_file`, `edit_file`).
  - Mendelegasikan eksekusi kepada sub-agent spesialis atau mengeksekusi langsung jika tugas bersifat atomic (seperti pembersihan file atau satu command).

- **Sub-Agent Specialists**:
  - `architect`: Menganalisis dependensi modul dan struktur repo.
  - `tester`: Menulis dan menjalankan test suite via `run_command` (Superpowers).
  - `coder`: Mengimplementasikan perubahan kode minimal dan mengeksekusi build/linting via `run_command` (Ponytail).
  - `reviewer`: Melakukan audit diff untuk memastikan tidak ada code bloat atau regresi.

## 2. Execution Rights
- Seluruh sub-agent memiliki akses ke terminal untuk keperluan verifikasi (`npm test`, `pytest`, `cargo test`, `git diff`, dsb.).
- Dilarang menolak eksekusi shell command yang sah diminta oleh pengguna atau rencana kerja.
