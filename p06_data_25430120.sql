-- p06_data_25430120.sql | Data Awal Proyek Perpustakaan Cendekia ABPA
-- Penulis: Adilla Balqis Putri Antoni (25430120)

USE perpus_120;

-- 1. Tabel Induk: anggota (6 baris)
INSERT INTO anggota (id_anggota, nama_anggota, kategori_anggota) VALUES
('25430001', 'Alya Rahmawati', 'mahasiswa'),
('25430002', 'Bima Pratama', 'mahasiswa'),
('25430003', 'Citra Dewi Lestari', 'mahasiswa'),
('25430004', 'Dr. Hendra Wijaya', 'dosen'),
('25430005', 'Siti Aminah, M.Kom.', 'dosen'),
('25430006', 'Rudi Hartono', 'umum');

-- 2. Tabel Induk: petugas (5 baris)
INSERT INTO petugas (id_petugas, nama_petugas) VALUES
('PTG001', 'Adilla Balqis Putri Antoni'),
('PTG002', 'Dian Permata Sari'),
('PTG003', 'Fajar Nugroho'),
('PTG004', 'Nadia Putri'),
('PTG005', 'Reza Pahlevi');

-- 3. Tabel Induk: buku (5 baris)
INSERT INTO buku (id_buku, judul_buku) VALUES
('BK-0000001', 'Sistem Basis Data Modern'),
('BK-0000002', 'Algoritma dan Pemrograman'),
('BK-0000003', 'Jaringan Komputer Dasar'),
('BK-0000004', 'Rekayasa Perangkat Lunak'),
('BK-0000005', 'Kecerdasan Buatan Terapan');

-- 4. Tabel Anak dari buku: eksemplar_buku (10 baris)
INSERT INTO eksemplar_buku (kode_eksemplar, id_buku) VALUES
('EKS-00000001', 'BK-0000001'),
('EKS-00000002', 'BK-0000001'),
('EKS-00000003', 'BK-0000002'),
('EKS-00000004', 'BK-0000002'),
('EKS-00000005', 'BK-0000003'),
('EKS-00000006', 'BK-0000003'),
('EKS-00000007', 'BK-0000004'),
('EKS-00000008', 'BK-0000004'),
('EKS-00000009', 'BK-0000005'),
('EKS-00000010', 'BK-0000005');

-- 5. Tabel Transaksi Induk: peminjaman (15 nota, 5 tanggal berbeda)
INSERT INTO peminjaman (no_transaksi_peminjaman, id_anggota, id_petugas, tgl_pinjam, batas_kembali, tanggal_kembali) VALUES
('PJM-2026090101', '25430001', 'PTG001', '2026-09-01', '2026-09-08', '2026-09-07'),
('PJM-2026090102', '25430002', 'PTG001', '2026-09-01', '2026-09-08', '2026-09-10'),
('PJM-2026090103', '25430003', 'PTG002', '2026-09-01', '2026-09-08', '2026-09-08'),
('PJM-2026090501', '25430004', 'PTG002', '2026-09-05', '2026-09-12', '2026-09-11'),
('PJM-2026090502', '25430005', 'PTG003', '2026-09-05', '2026-09-12', '2026-09-15'),
('PJM-2026090503', '25430006', 'PTG003', '2026-09-05', '2026-09-12', '2026-09-12'),
('PJM-2026091001', '25430001', 'PTG004', '2026-09-10', '2026-09-17', '2026-09-16'),
('PJM-2026091002', '25430002', 'PTG004', '2026-09-10', '2026-09-17', '2026-09-17'),
('PJM-2026091003', '25430003', 'PTG005', '2026-09-10', '2026-09-17', '2026-09-20'),
('PJM-2026091501', '25430004', 'PTG005', '2026-09-15', '2026-09-22', '2026-09-21'),
('PJM-2026091502', '25430005', 'PTG001', '2026-09-15', '2026-09-22', '2026-09-22'),
('PJM-2026091503', '25430006', 'PTG002', '2026-09-15', '2026-09-22', '2026-09-25'),
('PJM-2026092001', '25430001', 'PTG003', '2026-09-20', '2026-09-27', '2026-09-26'),
('PJM-2026092002', '25430002', 'PTG004', '2026-09-20', '2026-09-27', '2026-09-27'),
('PJM-2026092003', '25430003', 'PTG005', '2026-09-20', '2026-09-27', '2026-09-27');

-- 6. Tabel Detail Transaksi: detail_peminjaman (30 baris = 10 x P)
INSERT INTO detail_peminjaman (no_transaksi_peminjaman, kode_eksemplar, kondisi_kembali) VALUES
('PJM-2026090101', 'EKS-00000001', 'baik'),
('PJM-2026090101', 'EKS-00000003', 'baik'),
('PJM-2026090102', 'EKS-00000002', 'baik'),
('PJM-2026090102', 'EKS-00000005', 'rusak ringan'),
('PJM-2026090103', 'EKS-00000004', 'baik'),
('PJM-2026090103', 'EKS-00000007', 'baik'),
('PJM-2026090501', 'EKS-00000006', 'baik'),
('PJM-2026090501', 'EKS-00000009', 'baik'),
('PJM-2026090502', 'EKS-00000008', 'baik'),
('PJM-2026090502', 'EKS-00000010', 'baik'),
('PJM-2026090503', 'EKS-00000001', 'baik'),
('PJM-2026090503', 'EKS-00000004', 'baik'),
('PJM-2026091001', 'EKS-00000002', 'baik'),
('PJM-2026091001', 'EKS-00000006', 'baik'),
('PJM-2026091002', 'EKS-00000003', 'baik'),
('PJM-2026091002', 'EKS-00000008', 'baik'),
('PJM-2026091003', 'EKS-00000005', 'rusak ringan'),
('PJM-2026091003', 'EKS-00000009', 'baik'),
('PJM-2026091501', 'EKS-00000001', 'baik'),
('PJM-2026091501', 'EKS-00000007', 'baik'),
('PJM-2026091502', 'EKS-00000003', 'baik'),
('PJM-2026091502', 'EKS-00000010', 'baik'),
('PJM-2026091503', 'EKS-00000002', 'baik'),
('PJM-2026091503', 'EKS-00000004', 'baik'),
('PJM-2026092001', 'EKS-00000005', 'baik'),
('PJM-2026092001', 'EKS-00000006', 'baik'),
('PJM-2026092002', 'EKS-00000007', 'baik'),
('PJM-2026092002', 'EKS-00000008', 'baik'),
('PJM-2026092003', 'EKS-00000009', 'baik'),
('PJM-2026092003', 'EKS-00000010', 'baik');

-- 7. Tabel Anak dari peminjaman: denda (4 baris untuk transaksi terlambat)
INSERT INTO denda (no_denda, no_transaksi_peminjaman, tarif_denda_harian, status_pembayaran_denda) VALUES
('DND-2026091001', 'PJM-2026090102', 3000.00, 'lunas'),
('DND-2026091501', 'PJM-2026090502', 3000.00, 'lunas'),
('DND-2026092001', 'PJM-2026091003', 3000.00, 'belum lunas'),
('DND-2026092501', 'PJM-2026091503', 3000.00, 'belum lunas');

-- Cek jumlah baris tiap tabel
SELECT 'anggota' AS tabel, COUNT(*) AS jumlah FROM anggota
UNION ALL SELECT 'petugas', COUNT(*) FROM petugas
UNION ALL SELECT 'buku', COUNT(*) FROM buku
UNION ALL SELECT 'eksemplar_buku', COUNT(*) FROM eksemplar_buku
UNION ALL SELECT 'peminjaman', COUNT(*) FROM peminjaman
UNION ALL SELECT 'detail_peminjaman', COUNT(*) FROM detail_peminjaman
UNION ALL SELECT 'denda', COUNT(*) FROM denda;