-- p10_join_kopma___NIM__.sql
-- Pertemuan 10 - JOIN pada Kopma. Pemilik: __NAMA__ (__NIM__)
-- PRASYARAT: kopma_data_lanjutan.sql (dari dosen) sudah dimuat, seperti Pertemuan 9.
-- Jalankan: mysql -u mhs___3D__ -p kopma___3D__ < p10_join_kopma___NIM__.sql

USE kopma___3D__;
SET SESSION sql_mode = CONCAT(@@sql_mode, ',ONLY_FULL_GROUP_BY');

-- Q01 | KI-02 Lima barang terlaris bulan Oktober 2026
-- Jalur ERD: barang -> detail_penjualan -> penjualan
-- Harapan (modul): Roti Cokelat (18) di urutan teratas, disusul Penghapus (15)
SELECT b.kode_barang, b.nama_barang, SUM(d.qty_detail_penjualan) AS terjual
FROM detail_penjualan d
JOIN barang    b ON b.id_barang    = d.id_barang
JOIN penjualan p ON p.id_penjualan = d.id_penjualan
WHERE p.tgl_penjualan >= '2026-10-01' AND p.tgl_penjualan < '2026-11-01'
GROUP BY b.id_barang, b.kode_barang, b.nama_barang
ORDER BY terjual DESC
LIMIT 5;

-- Q02 | KI-04 Lima anggota dengan belanja terbesar
-- Jalur ERD: anggota -> penjualan -> detail_penjualan
-- Harapan: cocokkan dengan Gambar 10.2 pada modul
SELECT a.no_anggota, a.nama_anggota,
       COUNT(DISTINCT p.id_penjualan) AS nota,
       SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) AS belanja
FROM anggota a
JOIN penjualan p        ON p.id_anggota   = a.id_anggota
JOIN detail_penjualan d ON d.id_penjualan = p.id_penjualan
GROUP BY a.id_anggota, a.no_anggota, a.nama_anggota
ORDER BY belanja DESC
LIMIT 5;

-- Q03 | Barang yang belum pernah terjual (LEFT JOIN, syarat di HAVING)
-- Jalur ERD: barang -> detail_penjualan (opsional)
-- Harapan (modul): MKN-004 Wafer Cokelat
SELECT b.kode_barang, b.nama_barang, COUNT(d.id_barang) AS baris_terjual
FROM barang b
LEFT JOIN detail_penjualan d ON d.id_barang = b.id_barang
GROUP BY b.id_barang, b.kode_barang, b.nama_barang
HAVING COUNT(d.id_barang) = 0;
-- Percobaan Titik Analisis 2: ganti COUNT(d.id_barang) menjadi COUNT(*) di salinan kueri ini,
-- catat apa yang berubah dan jelaskan sendiri (kaitkan dengan perilaku COUNT terhadap NULL, Tabel 9.1).

-- Q04 | Bukti perkalian Kartesius (hanya untuk dipelajari; JANGAN dipakai untuk agregasi)
-- Harapan: ISI SENDIRI (hitung dulu: jumlah baris penjualan x jumlah baris detail_penjualan; modul menyebut 75 x 146 = 10.950)
SELECT COUNT(*) AS tanpa_syarat FROM penjualan, detail_penjualan;
SELECT COUNT(*) AS dengan_syarat
FROM penjualan p JOIN detail_penjualan d ON d.id_penjualan = p.id_penjualan;

-- Titik Analisis 1: kueri gabungan "barang laris tetapi stok di bawah minimum" untuk petugas gudang -> TULIS SENDIRI.
-- Titik Analisis 3: satu cara cepat mendeteksi Kartesius sebelum agregasi -> jawab di laporan.

-- ===== E. Latihan (TULIS SENDIRI) =====
-- E.1 Nota Oktober + nama kasir + nama anggota; pembeli umum tampil "Umum" (petunjuk: LEFT JOIN anggota + IFNULL/COALESCE)
-- E.2 Buktikan AB-04: nota berisi Pulpen Gel 0.5 sebelum dan sesudah 15 Oktober, tampilkan
--     harga_satuan_detail_penjualan dan harga_jual_barang saat ini
