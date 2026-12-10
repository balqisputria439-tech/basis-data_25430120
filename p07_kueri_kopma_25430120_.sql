-- p07_kueri_kopma_25430120_.sql
-- Pertemuan 7 - SELECT dan fungsi skalar pada Kopma. Pemilik: Adilla Balqis Putri Antoni (25430120)
-- Jalankan: mysql -u mhs_120_ -p kopma_120_ < p07_kueri_kopma_25430120_.sql
-- Perhatian: "Hasil yang diharapkan" yang tertulis hanya berlaku jika data kamu masih seperti hasil
-- p06_data_kopma (barang & nota contoh). Data anggota/pemasok buatanmu sendiri, jadi harapannya TULIS SENDIRI
-- sebelum menjalankan kueri.

USE kopma_120;

-- ===== D.1 Proyeksi dan penyaringan =====

-- Q01 | KI-03 | Barang apa yang perlu dipesan ulang?
-- Harapan (dari data p06): 1 baris -> MKN-001 Roti Cokelat, stok 6, minimum 10, kurang 4
SELECT kode_barang, nama_barang, stok_barang, stok_min_barang,
       stok_min_barang - stok_barang AS kurang
FROM barang
WHERE stok_barang < stok_min_barang
ORDER BY kurang DESC;

-- Q02 | Barang kategori ATK atau minuman (IN)
-- Harapan: 3 baris (ATK: Buku Tulis 58, Pulpen Gel 0.5; minuman: Air Mineral 600)
SELECT kode_barang, nama_barang, kategori_barang
FROM barang
WHERE kategori_barang IN ('ATK','minuman')
ORDER BY kategori_barang, nama_barang;

-- Q03 | Nota pada rentang tanggal (BETWEEN). Batas atas DATETIME ditulis lengkap dengan jam
-- (Troubleshooting 2: tanggal tanpa jam dibaca pukul 00.00)
-- Harapan: daftar nota penjualan 24-25 Sep 2026 urut tgl_penjualan
SELECT no_nota_penjualan, tgl_penjualan, bayar_penjualan
FROM penjualan
WHERE tgl_penjualan BETWEEN '2026-09-24 00:00:00' AND '2026-09-25 23:59:59'
ORDER BY tgl_penjualan;

-- Q04 | Anggota tanpa nomor HP (IS NULL)
-- Harapan: 1 baris anggota dengan no_hp_anggota bernilai NULL
SELECT no_anggota, nama_anggota
FROM anggota
WHERE no_hp_anggota IS NULL;

-- (Titik Analisis 1: percobaan WHERE kurang > 0 dilakukan di klien interaktif, galatnya kamu catat sendiri.)

-- ===== D.2 Pola teks dan nilai kosong =====

-- Q05 | Label anggota yang mudah dibaca
-- CATATAN: pada modul alias kolom tanggal sama dengan nama kolom aslinya, sehingga ORDER BY memakai
-- ALIAS (teks dd-mm-yyyy) dan urutannya salah secara semantik tanpa galat. Di sini alias dibedakan (tgl_daftar).
-- Harapan: maks. 5 anggota bernama mengandung 'Ka', HP NULL jadi '-', status aktif jadi 'Diskon 5%'
SELECT CONCAT(nama_anggota, ' (', no_anggota, ')')   AS anggota,
       DATE_FORMAT(tgl_daftar_anggota, '%d-%m-%Y')    AS tgl_daftar,
       IFNULL(no_hp_anggota, '-')                     AS hp,
       CASE status_anggota WHEN 'aktif' THEN 'Diskon 5%'
                           ELSE 'Tanpa diskon' END    AS keterangan
FROM anggota
WHERE nama_anggota LIKE '%a%'
ORDER BY tgl_daftar_anggota DESC
LIMIT 5;

-- (Titik Analisis 2: tulis sendiri kueri IS NULL vs = NULL vs = '' di klien interaktif.)

-- ===== D.3 Tanggal dan perhitungan per baris =====

-- Q06 | Lama keanggotaan (hari) dan kategori baru (< 180 hari) / lama
-- CURDATE() berubah tiap hari: hasil tidak tetap, jadi catat tanggal saat kamu menjalankannya di laporan.
SELECT no_anggota, nama_anggota,
       DATEDIFF(CURDATE(), tgl_daftar_anggota) AS hari,
       IF(DATEDIFF(CURDATE(), tgl_daftar_anggota) < 180, 'baru', 'lama') AS kategori
FROM anggota
ORDER BY hari;

-- Q07 | Subtotal tiap baris detail nota contoh (PJ-2609-0142)
-- id_penjualan = 1 berlaku jika basis data baru dibangun ulang dan nota contoh adalah nota pertama.
-- Harapan (data p06): subtotal 12000, 13000, 4000. Bandingkan dengan nota di Modul 2.
SELECT id_barang, qty_detail_penjualan, harga_satuan_detail_penjualan,
       qty_detail_penjualan * harga_satuan_detail_penjualan AS subtotal
FROM detail_penjualan
WHERE id_penjualan = 1;

-- ===== E. Latihan (TULIS SENDIRI) =====
-- E.1 Nama barang huruf kapital + harga format "Rp4.000"  (petunjuk modul: FORMAT(harga_jual_barang, 0, 'id_ID'))
-- E.2 Kueri yang salah secara semantik tetapi tetap berjalan (mis. OR tanpa kurung), tunjukkan hasil salah, lalu perbaiki
SELECT kode_barang,
       UPPER(nama_barang) AS nama_kapital,
       FORMAT(harga_jual_barang, 0, 'id_ID') AS harga_id,
       CONCAT('Rp ', FORMAT(harga_jual_barang, 0)) AS harga_concat
FROM barang;

-- Salah (AND mengikat lebih dulu daripada OR)
SELECT kode_barang, nama_barang, kategori_barang, harga_jual_barang
FROM barang
WHERE kategori_barang = 'ATK' OR kategori_barang = 'minuman'
  AND harga_jual_barang <= 4000;

-- Perbaikan
SELECT kode_barang, nama_barang, kategori_barang, harga_jual_barang
FROM barang
WHERE (kategori_barang = 'ATK' OR kategori_barang = 'minuman')
  AND harga_jual_barang <= 4000;