-- p05_ddl_25430120.sql — DDL proyek: Perpustakaan Cendekia ABPA
-- Pemilik: Adilla Balqis Putri Antoni (25430120)   Basis data: perpus_120   Akun: mhs_120
-- Wajib dapat dijalankan ulang dari basis data kosong.

CREATE DATABASE IF NOT EXISTS perpus_120
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE perpus_120;

-- Hapus tabel lama (urutan anak -> induk agar bebas galat referensial)
DROP TABLE IF EXISTS denda;
DROP TABLE IF EXISTS detail_peminjaman;
DROP TABLE IF EXISTS peminjaman;
DROP TABLE IF EXISTS eksemplar_buku;
DROP TABLE IF EXISTS buku;
DROP TABLE IF EXISTS petugas;
DROP TABLE IF EXISTS anggota;

-- 1. Tabel Induk: anggota
CREATE TABLE anggota (
  id_anggota       CHAR(8)      NOT NULL,
  nama_lengkap     VARCHAR(100) NOT NULL,
  kategori_anggota ENUM('mahasiswa', 'dosen', 'umum') NOT NULL DEFAULT 'mahasiswa',
  CONSTRAINT pk_anggota PRIMARY KEY (id_anggota),
  CONSTRAINT ck_anggota_id CHECK (CHAR_LENGTH(id_anggota) = 8) -- AB-01: identitas anggota tetap 8 karakter
) ENGINE=InnoDB;

-- 2. Tabel Induk: petugas
CREATE TABLE petugas (
  id_petugas   CHAR(6)      NOT NULL,
  nama_petugas VARCHAR(100) NOT NULL,
  CONSTRAINT pk_petugas PRIMARY KEY (id_petugas),
  CONSTRAINT ck_petugas_id CHECK (CHAR_LENGTH(id_petugas) = 6) -- AB-08: kode petugas tetap 6 karakter
) ENGINE=InnoDB;

-- 3. Tabel Induk: buku (Katalog Judul)
CREATE TABLE buku (
  id_buku    CHAR(10)     NOT NULL,
  judul_buku VARCHAR(150) NOT NULL,
  CONSTRAINT pk_buku PRIMARY KEY (id_buku) -- AB-03: satu kode katalog mewakili satu judul buku
) ENGINE=InnoDB;

-- 4. Tabel Anak dari buku: eksemplar_buku (Salinan Fisik)
CREATE TABLE eksemplar_buku (
  kode_eksemplar CHAR(12) NOT NULL,
  id_buku        CHAR(10) NOT NULL,
  CONSTRAINT pk_eksemplar_buku PRIMARY KEY (kode_eksemplar), -- AB-03: setiap eksemplar fisik memiliki kode unik
  CONSTRAINT fk_eksemplar_buku FOREIGN KEY (id_buku) REFERENCES buku (id_buku)
    ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 5. Tabel Transaksi Induk: peminjaman
CREATE TABLE peminjaman (
  no_transaksi_peminjaman CHAR(14) NOT NULL,
  id_anggota              CHAR(8)  NOT NULL,
  id_petugas              CHAR(6)  NOT NULL,
  tgl_pinjam              DATE     NOT NULL,
  batas_kembali           DATE     NOT NULL,
  tanggal_kembali         DATE     NULL,
  CONSTRAINT pk_peminjaman PRIMARY KEY (no_transaksi_peminjaman), -- AB-01: satu nota untuk satu waktu & satu anggota
  CONSTRAINT fk_peminjaman_anggota FOREIGN KEY (id_anggota) REFERENCES anggota (id_anggota)
    ON DELETE RESTRICT,
  CONSTRAINT fk_peminjaman_petugas FOREIGN KEY (id_petugas) REFERENCES petugas (id_petugas)
    ON DELETE RESTRICT,
  CONSTRAINT ck_peminjaman_tanggal CHECK (batas_kembali >= tgl_pinjam) -- AB-04: batas kembali tidak boleh sebelum tanggal pinjam
) ENGINE=InnoDB;

-- 6. Tabel Detail Transaksi: detail_peminjaman
CREATE TABLE detail_peminjaman (
  no_transaksi_peminjaman CHAR(14) NOT NULL,
  kode_eksemplar          CHAR(12) NOT NULL,
  kondisi_kembali         ENUM('baik', 'rusak ringan', 'rusak berat', 'hilang') NULL DEFAULT NULL,
  CONSTRAINT pk_detail_peminjaman PRIMARY KEY (no_transaksi_peminjaman, kode_eksemplar), -- AB-02: unik per item dalam nota
  CONSTRAINT fk_detail_peminjaman FOREIGN KEY (no_transaksi_peminjaman) REFERENCES peminjaman (no_transaksi_peminjaman)
    ON DELETE CASCADE,
  CONSTRAINT fk_detail_eksemplar FOREIGN KEY (kode_eksemplar) REFERENCES eksemplar_buku (kode_eksemplar)
    ON DELETE RESTRICT
  -- Aturan batas maksimal pinjam (AB-02: maks 3 buku) melibatkan agregasi multi-baris sehingga ditangani di level aplikasi/trigger
) ENGINE=InnoDB;

-- 7. Tabel Anak dari peminjaman: denda
CREATE TABLE denda (
  no_denda                CHAR(14)      NOT NULL,
  no_transaksi_peminjaman CHAR(14)      NOT NULL,
  tarif_denda_harian      DECIMAL(10,2) NOT NULL DEFAULT 1000.00,
  status_pembayaran_denda ENUM('belum lunas', 'lunas') NOT NULL DEFAULT 'belum lunas',
  CONSTRAINT pk_denda PRIMARY KEY (no_denda),
  CONSTRAINT uq_denda_transaksi UNIQUE (no_transaksi_peminjaman), -- AB-06: satu nota peminjaman maksimal memiliki satu tagihan denda
  CONSTRAINT fk_denda_peminjaman FOREIGN KEY (no_transaksi_peminjaman) REFERENCES peminjaman (no_transaksi_peminjaman)
    ON DELETE CASCADE,
  CONSTRAINT ck_denda_tarif CHECK (tarif_denda_harian >= 0) -- AB-06: tarif denda harian tidak boleh negatif
) ENGINE=InnoDB;

