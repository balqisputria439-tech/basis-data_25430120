-- p07_kueri_25430120.sql
-- Adilla Balqis Putri Antoni (25430120)
-- Proyek: perpus_120

USE perpus_120;

-- Q1
-- Pertanyaan: Buku apa saja yang judulnya mengandung kata 'Data' atau berkode tertentu?
-- Hasil yang diharapkan: Daftar id_buku dan judul_buku berhuruf kapital yang cocok dengan filter.
SELECT id_buku,
       UPPER(judul_buku) AS judul_kapital
FROM buku
WHERE judul_buku LIKE '%Data%'
   OR id_buku IN ('BK-001', 'BK-002', 'BK-003')
ORDER BY id_buku;

-- Q2
-- Pertanyaan: Peminjaman mana pada periode tertentu yang belum dikembalikan dan berapa selisih harinya?
-- Hasil yang diharapkan: Transaksi belum kembali (tanggal_kembali IS NULL) beserta status dan selisih hari.
SELECT no_transaksi_peminjaman,
       id_anggota,
       DATE_FORMAT(tgl_pinjam, '%d-%m-%Y') AS tgl_pinjam_fmt,
       ABS(DATEDIFF(batas_kembali, tgl_pinjam)) AS durasi_hari,
       CASE
         WHEN tanggal_kembali IS NULL THEN 'Belum Kembali'
         ELSE 'Sudah Kembali'
       END AS status_pinjam
FROM peminjaman
WHERE tgl_pinjam BETWEEN '2026-09-01' AND '2026-12-31'
  AND tanggal_kembali IS NULL
ORDER BY tgl_pinjam DESC;