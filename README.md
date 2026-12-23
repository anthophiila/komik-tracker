# Komik Tracker & Chapter Journal

Aplikasi web pencatat koleksi bacaan komik (Manga, Manhwa, dan Manhua) pribadi yang dilengkapi fitur *journaling* dan penilaian per *chapter*. Dibuat untuk memenuhi tugas ujian akhir praktikum Pemrograman Web.

## Fitur Utama (Rencana)
- **Pencarian Komik (Public API):** Mencari judul komik dari API eksternal (Jikan API / Kitsu API) tanpa harus menginput metadata manual.
- **Koleksi Pribadi (CRUD):** Menyimpan komik ke database lokal, memfilter berdasarkan status baca (*Reading*, *Completed*, *Plan to Read*), mengubah status, dan menghapus komik.
- **Validasi Duplikat:** Mencegah penyimpanan komik yang sama dua kali ke database (`HTTP 409 Conflict`).
- **Chapter Journal:** Mencatat progres nomor *chapter*, impresi pribadi, dan rating per sesi baca yang terelasi langsung dengan tabel komik (`ON DELETE CASCADE`).
- **Offline Ready:** Dilengkapi *seed data* di MySQL agar fitur koleksi dan jurnal tetap berjalan lancar saat demo tanpa koneksi internet.

## Tech Stack
- **Frontend:** React.js (Vite), JavaScript (`fetch` API), CSS, Lucide React
- **Backend:** PHP (RESTful JSON API, PDO, CORS headers)
- **Database:** MySQL (Laragon)
- **External API:** Jikan API (atau Kitsu API sebagai alternatif)

## Struktur Folder
```text
komik-tracker/
├── .gitignore
├── README.md
├── backend/
│   ├── database.sql      # Skema tabel & seed data awal
│   ├── config/
│   │   └── db.php        # Koneksi MySQL & header CORS
│   └── api/              # Endpoint REST JSON API (komik & jurnal)
└── frontend/
    └── src/              # Komponen React & integrasi fetch API