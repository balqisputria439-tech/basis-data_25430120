-- p09_agregasi_25430120.sql - Laporan ringkasan proyek: Perpustakaan Cendekia ABPA
-- Pemilik: Adilia Balqis Putri Antoni (25430120) Basis data: perpus_120

USE perpus_120;

SET SESSION sql_mode = CONCAT(@@sql_mode, ',ONLY_FULL_GROUP_BY');

-- R01 | KI-01 | Jumlah peminjaman unik dan total eksemplar dipinjam per kategori anggota (WITH ROLLUP)
-- Pertanyaan : Berapa jumlah transaksi peminjaman dan total eksemplar yang dipinjam berdasarkan kategori anggota?
-- Harapan    : Tampil rincian per kategori anggota (mahasiswa, dosen, umum) beserta baris NULL sebagai grand total.
SELECT a.kategori_anggota,
       COUNT(DISTINCT p.no_transaksi_peminjaman) AS total_transaksi,
       COUNT(dp.kode_eksemplar) AS total_eksemplar_dipinjam
FROM anggota a
LEFT JOIN peminjaman p ON p.id_anggota = a.id_anggota
LEFT JOIN detail_peminjaman dp ON dp.no_transaksi_peminjaman = p.no_transaksi_peminjaman
GROUP BY a.kategori_anggota WITH ROLLUP;

-- R02 | KI-02 | Rekapitulasi peminjaman bulanan per petugas (WITH ROLLUP)
-- Pertanyaan : Berapa jumlah transaksi peminjaman yang dilayani setiap petugas per bulan beserta subtotalnya?
-- Harapan    : Tampil rincian per bulan dan petugas dengan baris subtotal bulanan dan grand total (NULL).
SELECT DATE_FORMAT(p.tgl_pinjam, '%Y-%m') AS bulan,
       pt.nama_petugas,
       COUNT(p.no_transaksi_peminjaman) AS jumlah_transaksi
FROM peminjaman p
JOIN petugas pt ON pt.id_petugas = p.id_petugas
GROUP BY DATE_FORMAT(p.tgl_pinjam, '%Y-%m'), pt.nama_petugas WITH ROLLUP;

-- R03 | KI-03 | Judul buku dengan frekuensi peminjaman lebih dari 1 kali (HAVING)
-- Pertanyaan : Judul buku apa saja yang paling sering dipinjam (lebih dari 1 kali transaksi)?
-- Harapan    : Hanya menampilkan judul buku dengan jumlah peminjaman > 1 menggunakan klausa HAVING.
SELECT b.id_buku,
       b.judul_buku,
       COUNT(DISTINCT eb.kode_eksemplar) AS jumlah_eksemplar,
       COUNT(dp.no_transaksi_peminjaman) AS kali_dipinjam
FROM buku b
JOIN eksemplar_buku eb ON eb.id_buku = b.id_buku
JOIN detail_peminjaman dp ON dp.kode_eksemplar = eb.kode_eksemplar
GROUP BY b.id_buku, b.judul_buku
HAVING COUNT(dp.no_transaksi_peminjaman) > 1;

-- R04 | KI-04 | Total tagihan denda berdasarkan status pembayaran (HAVING)
-- Pertanyaan : Berapa total nominal tarif denda harian dan jumlah kasus denda per status pembayaran?
-- Harapan    : Menampilkan rekap denda yang memiliki total tagihan di atas Rp1.000,00.
SELECT d.status_pembayaran_denda,
       COUNT(d.no_denda) AS jumlah_kasus,
       SUM(d.tarif_denda_harian) AS total_tarif_harian,
       AVG(d.tarif_denda_harian) AS rata_tarif_harian
FROM denda d
GROUP BY d.status_pembayaran_denda
HAVING SUM(d.tarif_denda_harian) > 1000;

-- R05 | KI-05 | Rekapitulasi kondisi fisik eksemplar buku saat pengembalian
-- Pertanyaan : Bagaimana distribusi kondisi fisik eksemplar buku pada setiap transaksi pengembalian?
-- Harapan    : Menampilkan jumlah eksemplar per kategori kondisi_kembali (baik, rusak ringan, rusak berat, hilang).
SELECT COALESCE(dp.kondisi_kembali, 'belum kembali') AS status_kondisi,
       COUNT(*) AS jumlah_eksemplar,
       COUNT(DISTINCT dp.no_transaksi_peminjaman) AS jumlah_transaksi
FROM detail_peminjaman dp
GROUP BY status_kondisi;