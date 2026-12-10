-- p10_join___NIM__.sql - kueri lintas tabel proyek: <ISI nama organisasi>
-- Pemilik: __NAMA__ (__NIM__)   Basis data: __TEMA_____3D__
--
-- KETENTUAN (hapus blok ini setelah selesai):
--  * Minimal 5 kueri lintas tabel yang menjawab KI proyek (terutama KI yang kamu tandai "belum bisa satu tabel" di Pertemuan 7).
--  * Minimal: satu kueri 3 tabel, satu LEFT JOIN untuk data tanpa pasangan,
--    satu self join ATAU JOIN dengan agregasi.
--  * Tiap kueri memuat komentar JALUR ERD yang dilalui (merujuk ERD-mu sendiri), mis. "a -> b -> c".
--  * Tiap kueri juga: komentar KI, pertanyaan, hasil yang diharapkan (ditulis sebelum dijalankan).
--  * ONLY_FULL_GROUP_BY tetap aktif.
--
-- Kebiasaan yang mencegah galat: awali SEMUA kolom dengan alias tabel (ERROR 1052); syarat untuk tabel kanan
-- pada LEFT JOIN ditulis di ON, bukan WHERE (kalau tidak, LEFT JOIN berubah jadi INNER JOIN);
-- setiap JOIN harus bisa ditunjuk sebagai satu garis di ERD.
--
-- Pemetaan: [ ] 3 tabel  [ ] LEFT JOIN data tanpa pasangan  [ ] self join / JOIN+agregasi

USE __TEMA_____3D__;
SET SESSION sql_mode = CONCAT(@@sql_mode, ',ONLY_FULL_GROUP_BY');

-- J01 | KI-xx | ISI SENDIRI
-- Jalur ERD  : ...
-- Pertanyaan : ...
-- Harapan    : ... (ditulis sebelum dijalankan)
-- (kueri)
