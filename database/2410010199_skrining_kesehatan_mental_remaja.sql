-- NPM  : 2410010199
-- Judul: SKRINING KESEHATAN MENTAL REMAJA
-- Praktik PBO 2
-- (nama database diberi awalan NPM; CREATE DATABASE + USE ditambahkan di bawah)

-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 01 Des 2026 pada 11.39
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

CREATE DATABASE IF NOT EXISTS `2410010199_skrining_kesehatan_mental_remaja` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `2410010199_skrining_kesehatan_mental_remaja`;

--
-- Database: `2410010199_skrining_kesehatan_mental_remaja`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `bank_soal`
--

CREATE TABLE `bank_soal` (
  `id_soal` int(11) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `created_by` int(5) DEFAULT NULL,
  `id_group` int(11) DEFAULT NULL,
  `nilai_a` int(5) DEFAULT NULL,
  `nilai_b` int(5) DEFAULT NULL,
  `nilai_c` int(5) DEFAULT NULL,
  `opsi_a` text DEFAULT NULL,
  `opsi_b` text DEFAULT NULL,
  `opsi_c` text DEFAULT NULL,
  `soal` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `data_jawaban`
--

CREATE TABLE `data_jawaban` (
  `id_jawaban` int(11) NOT NULL,
  `id_soal` int(11) DEFAULT NULL,
  `id_user` int(11) DEFAULT NULL,
  `jawaban` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `data_users`
--

CREATE TABLE `data_users` (
  `created_at` datetime DEFAULT NULL,
  `id_user` int(11) NOT NULL,
  `jenis_kelamin` char(1) DEFAULT NULL,
  `kelas` varchar(20) DEFAULT NULL,
  `nama_lengkap` varchar(30) DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `group_soal`
--

CREATE TABLE `group_soal` (
  `id_group` int(11) NOT NULL,
  `nama_group` text DEFAULT NULL,
  `s_abnormal` int(11) DEFAULT NULL,
  `s_normal` int(11) DEFAULT NULL,
  `s_perobatan` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `menus`
--

CREATE TABLE `menus` (
  `color` varchar(20) DEFAULT NULL,
  `icon` text DEFAULT NULL,
  `id` int(11) NOT NULL,
  `level` int(11) DEFAULT NULL,
  `link` text DEFAULT NULL,
  `nama_menu` varchar(50) DEFAULT NULL,
  `sub_menu` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `alamat` text DEFAULT NULL,
  `cookie` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `foto` varchar(50) DEFAULT NULL,
  `hp` varchar(20) DEFAULT NULL,
  `jenis_kelamin` char(1) DEFAULT NULL,
  `level` int(11) DEFAULT NULL,
  `nama_lengkap` varchar(50) DEFAULT NULL,
  `password` text DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `tempat_lahir` varchar(30) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `user`
--

INSERT INTO `user` (`id`, `alamat`, `cookie`, `created_at`, `email`, `foto`, `hp`, `jenis_kelamin`, `level`, `nama_lengkap`, `password`, `status`, `tanggal_lahir`, `tempat_lahir`, `username`) VALUES
(1, 'Banjarmasin', NULL, NULL, 'rahmahm344@gmail.com', '', '08123456789', 'P', 1, 'Maulida Rahmah', '12345', 1, '2005-10-21', 'Banjarmasin', 'maulida');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users_group`
--

CREATE TABLE `users_group` (
  `id_group` int(11) NOT NULL,
  `level` int(11) DEFAULT NULL,
  `link` text DEFAULT NULL,
  `nama_group` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `bank_soal`
--
ALTER TABLE `bank_soal`
  ADD PRIMARY KEY (`id_soal`),
  ADD KEY `idx_bank_soal_group` (`id_group`);

--
-- Indeks untuk tabel `data_jawaban`
--
ALTER TABLE `data_jawaban`
  ADD PRIMARY KEY (`id_jawaban`),
  ADD KEY `idx_jawaban_soal` (`id_soal`),
  ADD KEY `idx_jawaban_user` (`id_user`);

--
-- Indeks untuk tabel `data_users`
--
ALTER TABLE `data_users`
  ADD PRIMARY KEY (`id_user`);

--
-- Indeks untuk tabel `group_soal`
--
ALTER TABLE `group_soal`
  ADD PRIMARY KEY (`id_group`);

--
-- Indeks untuk tabel `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `users_group`
--
ALTER TABLE `users_group`
  ADD PRIMARY KEY (`id_group`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `bank_soal`
--
ALTER TABLE `bank_soal`
  MODIFY `id_soal` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `data_jawaban`
--
ALTER TABLE `data_jawaban`
  MODIFY `id_jawaban` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `data_users`
--
ALTER TABLE `data_users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `group_soal`
--
ALTER TABLE `group_soal`
  MODIFY `id_group` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `menus`
--
ALTER TABLE `menus`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `users_group`
--
ALTER TABLE `users_group`
  MODIFY `id_group` int(11) NOT NULL AUTO_INCREMENT;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `bank_soal`
--
ALTER TABLE `bank_soal`
  ADD CONSTRAINT `fk_bank_soal_group` FOREIGN KEY (`id_group`) REFERENCES `group_soal` (`id_group`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `data_jawaban`
--
ALTER TABLE `data_jawaban`
  ADD CONSTRAINT `fk_jawaban_soal` FOREIGN KEY (`id_soal`) REFERENCES `bank_soal` (`id_soal`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_jawaban_user` FOREIGN KEY (`id_user`) REFERENCES `data_users` (`id_user`) ON UPDATE CASCADE;
--
-- DATA CONTOH (ditambahkan; bukan bagian SQL asli)
--

-- 1) group_soal (kelompok instrumen) -> dikelola oleh form "Pengelolaan Group Soal"
INSERT IGNORE INTO `group_soal` (`id_group`, `nama_group`, `s_abnormal`, `s_normal`, `s_perobatan`) VALUES
(1, 'Gejala Depresi', 3, 0, 5),
(2, 'Gejala Kecemasan', 3, 0, 5),
(3, 'Stres dan Penyesuaian Diri', 3, 0, 5);

-- 2) bank_soal (3 soal per group; pilihan a/b/c dengan nilai 0/1/2)
INSERT IGNORE INTO `bank_soal` (`id_soal`, `created_at`, `created_by`, `id_group`, `nilai_a`, `nilai_b`, `nilai_c`, `opsi_a`, `opsi_b`, `opsi_c`, `soal`) VALUES
(1, '2026-12-03 00:00:00', 1, 1, 0, 1, 2, 'Tidak pernah', 'Kadang-kadang', 'Sering', 'Saya merasa sedih atau murung tanpa sebab yang jelas.'),
(2, '2026-12-03 00:00:00', 1, 1, 0, 1, 2, 'Tidak pernah', 'Kadang-kadang', 'Sering', 'Saya kehilangan minat pada kegiatan yang biasanya saya sukai.'),
(3, '2026-12-03 00:00:00', 1, 1, 0, 1, 2, 'Tidak pernah', 'Kadang-kadang', 'Sering', 'Saya merasa lelah dan tidak bersemangat sepanjang hari.'),
(4, '2026-12-03 00:00:00', 1, 2, 0, 1, 2, 'Tidak pernah', 'Kadang-kadang', 'Sering', 'Saya merasa cemas atau khawatir berlebihan.'),
(5, '2026-12-03 00:00:00', 1, 2, 0, 1, 2, 'Tidak pernah', 'Kadang-kadang', 'Sering', 'Saya sulit bersantai karena pikiran yang terus berputar.'),
(6, '2026-12-03 00:00:00', 1, 2, 0, 1, 2, 'Tidak pernah', 'Kadang-kadang', 'Sering', 'Jantung saya berdebar atau tangan berkeringat saat merasa gugup atau takut.'),
(7, '2026-12-03 00:00:00', 1, 3, 0, 1, 2, 'Tidak pernah', 'Kadang-kadang', 'Sering', 'Saya merasa terbebani oleh tugas sekolah atau masalah di rumah.'),
(8, '2026-12-03 00:00:00', 1, 3, 0, 1, 2, 'Tidak pernah', 'Kadang-kadang', 'Sering', 'Saya mudah marah atau tersinggung.'),
(9, '2026-12-03 00:00:00', 1, 3, 0, 1, 2, 'Tidak pernah', 'Kadang-kadang', 'Sering', 'Saya sulit tidur karena memikirkan masalah.');

-- 3) users_group (level pengguna; level 1 = level user admin yang sudah ada di tabel `user`)
INSERT IGNORE INTO `users_group` (`id_group`, `level`, `link`, `nama_group`) VALUES
(1, 1, NULL, 'Admin'),
(2, 2, NULL, 'Remaja');

-- Tidak diisi: data_users dan data_jawaban (terisi saat remaja memakai aplikasi),
-- menus (artikel tidak merinci isinya).

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
