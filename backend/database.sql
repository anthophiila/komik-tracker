CREATE DATABASE IF NOT EXISTS db_komik_tracker
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE db_komik_tracker;

-- Tabel utama: koleksi komik
CREATE TABLE IF NOT EXISTS comics (
    id INT AUTO_INCREMENT PRIMARY KEY,
    kitsu_id VARCHAR(50) NOT NULL UNIQUE,
    title VARCHAR(255) NOT NULL,
    subtype VARCHAR(50) DEFAULT 'manga',
    total_chapters INT NULL,
    release_status VARCHAR(50) DEFAULT 'current',
    read_status ENUM('Reading', 'Completed', 'Plan to Read') DEFAULT 'Plan to Read',
    cover_url TEXT NULL,
    synopsis TEXT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Tabel relasi 1-to-Many: catatan & rating per chapter
CREATE TABLE IF NOT EXISTS chapter_journals (
    id INT AUTO_INCREMENT PRIMARY KEY,
    comic_id INT NOT NULL,
    chapter_number DECIMAL(6,1) NOT NULL,
    rating TINYINT UNSIGNED NOT NULL CHECK (rating BETWEEN 1 AND 10),
    notes TEXT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_journal_comic
        FOREIGN KEY (comic_id) REFERENCES comics(id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- Seed data awal (6 komik) untuk demo offline / kondisi awal aplikasi
INSERT INTO comics (kitsu_id, title, subtype, total_chapters, release_status, read_status, cover_url, synopsis) VALUES
('1001', 'Solo Leveling', 'manhwa', 179, 'finished', 'Completed', NULL, 'Sung Jinwoo, hunter terlemah di dunia, mendapat akses ke sistem misterius yang memungkinkannya naik level tanpa batas.'),
('1002', 'One Piece', 'manga', NULL, 'current', 'Reading', NULL, 'Petualangan Monkey D. Luffy dan kru Bajak Laut Topi Jerami mencari harta karun legendaris One Piece.'),
('1003', 'Vagabond', 'manga', 327, 'finished', 'Reading', NULL, 'Kisah fiksi kehidupan Miyamoto Musashi dalam pencarian makna sejati dari kekuatan dan ilmu pedang.'),
('1004', 'Omniscient Reader', 'manhwa', NULL, 'current', 'Plan to Read', NULL, 'Satu-satunya pembaca novel web yang tamat harus bertahan hidup ketika dunia nyata berubah mengikuti alur cerita novel tersebut.'),
('1005', 'Tower of God', 'manhwa', NULL, 'current', 'Plan to Read', NULL, 'Bam memasuki menara misterius demi mengejar sahabatnya, Rachel, dengan menghadapi berbagai ujian di setiap lantai.'),
('1006', 'Berserk', 'manga', NULL, 'current', 'Reading', NULL, 'Perjalanan gelap Guts, pendekar bayaran berpedang besar, melawan takdir dan kekuatan iblis.');

-- Seed data awal jurnal chapter
INSERT INTO chapter_journals (comic_id, chapter_number, rating, notes) VALUES
(1, 1.0, 8, 'Pembukaan dungeon ganda langsung bikin penasaran, atmosfernya tegang banget.'),
(1, 110.0, 10, 'Arc Pulau Jeju jadi titik puncak hype, koreografi pertarungannya solid.'),
(2, 1000.0, 9, 'Chapter monumental, eksekusi dialog dan panel penutupnya kerasa banget.'),
(3, 127.0, 10, 'Arc bertani dan refleksi Musashi bikin tempo cerita melambat tapi sangat dalam.'),
(6, 1.0, 9, 'Gaya gambar dan tone ceritanya berat tapi langsung kuat sejak halaman awal.');