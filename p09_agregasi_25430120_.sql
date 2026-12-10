-- p09_agregasi___NIM__.sql - laporan ringkasan proyek: <ISI nama organisasi>
-- Pemilik: __NAMA__ (__NIM__)   Basis data: __TEMA_____3D__
--
-- KETENTUAN (hapus blok ini setelah selesai):
--  * Minimal 5 laporan ringkasan, tiap laporan dipetakan ke satu KI proyek.
--  * Minimal satu laporan memakai HAVING dan satu memakai WITH ROLLUP.
--  * Semua kueri dijalankan dengan ONLY_FULL_GROUP_BY aktif (baris SET di bawah).
--  * Tiap laporan minimal 3 kelompok. Jika datamu belum cukup, TAMBAHKAN data transaksi di p06_data_<NIM>.sql
--    (bukan INSERT manual di klien) agar skrip tetap dapat dibangun ulang.
--  * Tiap kueri: komentar KI, pertanyaan, dan hasil yang diharapkan yang ditulis sebelum dijalankan.
--  * Angka hasil harus berasal dari datamu (parameter P = __P__). Hasil identik dengan mahasiswa tema lain = tanda data tidak dibuat sendiri.
--
-- Tips kepercayaan hasil: tulis dulu JOIN-nya tanpa agregat, hitung barisnya, baru tambahkan GROUP BY
-- (angka berlipat = JOIN ke dua tabel anak sekaligus; Troubleshooting 2). Ingat: AVG mengabaikan NULL.

USE __TEMA_____3D__;

SET SESSION sql_mode = CONCAT(@@sql_mode, ',ONLY_FULL_GROUP_BY');

-- R01 | KI-xx | ISI SENDIRI
-- Pertanyaan  : ...
-- Harapan     : ... (ditulis sebelum dijalankan)
-- (kueri)

-- Pemetaan: [ ] HAVING  [ ] WITH ROLLUP  [ ] COUNT(DISTINCT)  [ ] >= 3 kelompok per laporan
