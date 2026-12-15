-- p09_agregasi_kopma_25430120_.sql
-- Pertemuan 9 - Fungsi agregat dan GROUP BY pada Kopma. Pemilik: Adilla Balqis Putri Antoni (25430120)
-- PRASYARAT: berkas kopma_data_lanjutan.sql dari DOSEN sudah dimuat (12 barang, 12 anggota, 75 nota).
--   Ganti nama basis data pada baris USE di berkas itu dengan kopma_120_, lalu:
--   mysql -u mhs_120 -p < kopma_data_lanjutan.sql
--   (Berkas itu mengosongkan tabel Kopma dan mengisinya ulang; data Modul 6 buatanmu akan tergantikan.)
-- Jalankan skrip ini: mysql -u mhs_120 -p kopma_120 < p09_agregasi_kopma_120_.sql

USE kopma_120;

-- Mode ketat pengelompokan, wajib sejak modul ini (berlaku untuk sesi ini saja)
SET SESSION sql_mode = CONCAT(@@sql_mode, ',ONLY_FULL_GROUP_BY');

-- Q01 | Pemeriksaan data lanjutan
-- Harapan (modul): 75 nota, dari 2 September sampai 31 Oktober 2026. Jika berbeda, muat ulang data.
SELECT COUNT(*) AS nota, MIN(tgl_penjualan) AS awal, MAX(tgl_penjualan) AS akhir FROM penjualan;

-- Q02 | Total satu nota (pertanyaan yang tertunda dari Pertemuan 7)
-- Harapan: 1 baris menampilkan no_nota_penjualan 'PJ-2609-009' dengan jumlah total belanja dari akumulasi qty * harga satuan di detail_penjualan.
SELECT p.no_nota_penjualan,
       SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) AS jumlah
FROM penjualan p
JOIN detail_penjualan d ON d.id_penjualan = p.id_penjualan
WHERE p.no_nota_penjualan = 'PJ-2609-0001'
GROUP BY p.id_penjualan, p.no_nota_penjualan;

-- Q03 | KI-01 Omzet harian minggu pertama September, dengan baris total (WITH ROLLUP)
-- Harapan: Daftar jumlah nota dan omzet harian pada 1-7 september 2026, diakhiri 1 baris total (tanggal NULL) yang menjumlahkan seluruh nota dan omzet minggu tersebut. 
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
-- Harapan: Empty set (tidak ada kasir yang melayanilebih dari 20 nota, karena total nota periode September-Oktober adalah 75 nota yang terbagi ke beberapa kasir).
SELECT pt.kode_petugas, pt.nama_petugas, COUNT(*) AS nota
FROM penjualan p JOIN petugas pt ON pt.id_petugas = p.id_petugas
GROUP BY pt.id_petugas, pt.kode_petugas, pt.nama_petugas
HAVING COUNT(*) > 20;

-- Q06 | HAVING: barang yang total qty terjualnya kurang dari 10
SELECT b.kode_barang, b.nama_barang, SUM(d.qty_detail_penjualan) AS total_qty
FROM barang b
JOIN detail_penjualan d ON b.id_barang = d.id_barang
GROUP BY b.id_barang, b.kode_barang, b.nama_barang
HAVING SUM(d.qty_detail_penjualan) < 10;

-- ===== E. Latihan =====
-- E.1 Total nota lengkap dengan diskon 5% untuk anggota aktif (AR-02), bandingkan dengan bayar_penjualan;
-- tampilkan nota yang kembaliannya >= Rp4.000
SELECT 
    p.no_nota_penjualan,
    a.nama_anggota,
    SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) AS total_kotor,
    ROUND(SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) * 0.95, 0) AS total_bersih,
    p.bayar_penjualan,
    (p.bayar_penjualan - ROUND(SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) * 0.95, 0)) AS kembalian
FROM penjualan p
JOIN anggota a ON p.id_anggota = a.id_anggota
JOIN detail_penjualan d ON p.id_penjualan = d.id_penjualan
WHERE a.status_anggota = 'aktif'
GROUP BY p.id_penjualan, p.no_nota_penjualan, a.nama_anggota, p.bayar_penjualan
HAVING kembalian >= 4000
ORDER BY p.no_nota_penjualan;

-- E.2 Omzet per kategori barang per bulan dengan WITH ROLLUP; jelaskan arti setiap baris NULL
SELECT 
    DATE_FORMAT(p.tgl_penjualan, '%Y-%m') AS bulan,
    b.kategori_barang,
    COUNT(DISTINCT p.id_penjualan) AS jumlah_nota,
    SUM(d.qty_detail_penjualan * d.harga_satuan_detail_penjualan) AS omzet
FROM penjualan p
JOIN detail_penjualan d ON p.id_penjualan = d.id_penjualan
JOIN barang b ON d.id_barang = b.id_barang
GROUP BY bulan, b.kategori_barang WITH ROLLUP;
