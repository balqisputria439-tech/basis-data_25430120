-- install_uts___NIM__.sql
-- UTS Proyek Tahap 1 - pasang seluruh basis data proyek dari nol dengan satu perintah.
-- Pemilik: __NAMA__ (__NIM__)   Basis data: __TEMA_____3D__
--
-- Dijalankan DARI FOLDER REPOSITORI (SOURCE memakai alamat relatif terhadap folder kerja):
--   cd basisdata-__NIM__
--   mysql -u dev___3D__ -p < install_uts___NIM__.sql
--
-- Syarat: p05_ddl dan p06_data milikmu sudah dapat diulang dari kosong
-- (p05 berisi DROP TABLE IF EXISTS anak -> induk, p06 mengisi induk dulu).

SOURCE p05_ddl___NIM__.sql;
SOURCE p06_data___NIM__.sql;

-- Pemeriksaan cepat setelah pemasangan (perkiraan jumlah baris tabel InnoDB; gunakan COUNT(*) untuk angka pasti)
SELECT TABLE_NAME AS tabel, TABLE_ROWS AS perkiraan_baris
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = DATABASE()
ORDER BY TABLE_NAME;
