-- install_uts_25430120_.sql
-- UTS Proyek Tahap 1 - pasang seluruh basis data proyek dari nol dengan satu perintah.
-- Pemilik: Adilla Balqis Putri Antoni (25430120) | Basis data: perpus_120

-- Dijalankan DARI FOLDER REPOSITORI (SOURCE memakai alamat relatif terhadap folder kerja):
--   cd basisdata-25430120
--   mysql -u dev_120 -p < install_uts_25430120_.sql

-- Syarat: p05_ddl dan p06_data milikmu sudah dapat diulang dari kosong
-- (p05 berisi DROP TABLE IF EXISTS anak -> induk, p06 mengisi induk dulu).

SOURCE p05_ddl_25430120.sql;
SOURCE p06_data_25430120.sql;

-- Pemeriksaan cepat setelah pemasangan (perkiraan jumlah baris tabel InnoDB; gunakan COUNT(*) untuk angka pasti)
SELECT TABLE_NAME AS tabel, TABLE_ROWS AS perkiraan_baris
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = DATABASE()
ORDER BY TABLE_NAME;