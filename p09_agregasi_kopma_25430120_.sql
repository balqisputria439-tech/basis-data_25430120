-- p09_agregasi_kopma___NIM__.sql
-- Pertemuan 9 - Fungsi agregat dan GROUP BY pada Kopma. Pemilik: __NAMA__ (__NIM__)
-- PRASYARAT: berkas kopma_data_lanjutan.sql dari DOSEN sudah dimuat (12 barang, 12 anggota, 75 nota).
--   Ganti nama basis data pada baris USE di berkas itu dengan kopma___3D__, lalu:
--   mysql -u mhs___3D__ -p < kopma_data_lanjutan.sql
--   (Berkas itu mengosongkan tabel Kopma dan mengisinya ulang; data Modul 6 buatanmu akan tergantikan.)
-- Jalankan skrip ini: mysql -u mhs___3D__ -p kopma___3D__ < p09_agregasi_kopma___NIM__.sql

USE kopma___3D__;

-- Mode ketat pengelompokan, wajib sejak modul ini (berlaku untuk sesi ini saja)
SET SESSION sql_mode = CONCAT(@@sql_mode, ',ONLY_FULL_GROUP_BY');

-- Q01 | Pemeriksaan data lanjutan
-- Harapan (modul): 75 nota, dari 2 September sampai 31 Oktober 2026. Jika berbeda, muat ulang data.
SELECT COUNT(*) AS nota, MIN(tgl_penjualan) AS awal, MAX(tgl_penjualan) AS akhir FROM penjualan;

-- Q02 | Total satu nota (pertanyaan yang tertunda dari Pertemuan 7)
-- Harapan: ISI SENDIRI (hitung manual dari baris detailnya sebelum menjalankan)
SELECT p.no_nota_penjualan,
       SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) AS jumlah
FROM penjualan p
JOIN detail_penjualan d ON d.id_penjualan = p.id_penjualan
WHERE p.no_nota_penjualan = 'PJ-2609-0001'
GROUP BY p.id_penjualan, p.no_nota_penjualan;

-- Q03 | KI-01 Omzet harian minggu pertama September, dengan baris total (WITH ROLLUP)
-- Harapan: ISI SENDIRI. Baris terakhir (tanggal NULL) = total seluruh minggu.
SELECT DATE(p.tgl_penjualan) AS tanggal,
       COUNT(DISTINCT p.id_penjualan) AS nota,
       SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) AS omzet
FROM penjualan p
JOIN detail_penjualan d ON d.id_penjualan = p.id_penjualan
WHERE p.tgl_penjualan >= '2026-09-01' AND p.tgl_penjualan < '2026-09-08'
GROUP BY DATE(p.tgl_penjualan) WITH ROLLUP;

-- Q04 | KI-01 Omzet per bulan
-- Harapan (modul): September 39 nota (Rp691.000), Oktober 36 nota (Rp507.500)
SELECT DATE_FORMAT(p.tgl_penjualan, '%Y-%m') AS bulan,
       COUNT(DISTINCT p.id_penjualan) AS nota,
       SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) AS omzet
FROM penjualan p
JOIN detail_penjualan d ON d.id_penjualan = p.id_penjualan
GROUP BY DATE_FORMAT(p.tgl_penjualan, '%Y-%m') WITH ROLLUP;

-- Q05 | HAVING: kasir yang melayani lebih dari 20 nota
-- Harapan: ISI SENDIRI
SELECT pt.kode_petugas, pt.nama_petugas, COUNT(*) AS nota
FROM penjualan p JOIN petugas pt ON pt.id_petugas = p.id_petugas
GROUP BY pt.id_petugas, pt.kode_petugas, pt.nama_petugas
HAVING COUNT(*) > 20;

-- Q06 | HAVING: barang yang total qty terjualnya kurang dari 10
-- (TULIS SENDIRI - polanya sama dengan Q05: GROUP BY barang, SUM(qty_detail_penjualan), HAVING < 10)

-- Titik Analisis 1 (hapus kolom dari GROUP BY -> ERROR 1055), 2 (COUNT DISTINCT vs COUNT(*)), 3 (rata-rata belanja
-- per nota khusus anggota: WHERE atau HAVING?) dikerjakan dan dicatat sendiri.

-- ===== E. Latihan (TULIS SENDIRI) =====
-- E.1 Total nota lengkap dengan diskon 5% untuk anggota aktif (AB-02), bandingkan dengan bayar_penjualan,
--     tampilkan nota yang kembaliannya > Rp4.000
-- E.2 Omzet per kategori barang per bulan dengan WITH ROLLUP; jelaskan arti setiap baris NULL
