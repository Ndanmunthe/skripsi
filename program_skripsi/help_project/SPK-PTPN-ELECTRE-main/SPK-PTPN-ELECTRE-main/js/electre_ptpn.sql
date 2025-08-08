-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 08 Mar 2025 pada 02.08
-- Versi server: 8.0.30
-- Versi PHP: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `electre_ptpn`
--

--
-- Dumping data untuk tabel `alternatif`
--

INSERT INTO `alternatif` (`id_alternatif`, `kode_alternatif`, `nama_alternatif`, `jenis_kelamin`, `tanggal_input`) VALUES
(6, '2137689', 'Lentaria Simanjuntak', 'Perempuan', '2025-01-02'),
(7, '2178987', 'Sutarni', 'Perempuan', '2025-01-02'),
(8, '2187980', 'N.Simanjuntak', 'Perempuan', '2025-01-02'),
(9, '2187567', 'Lasmianto', 'Laki-laki', '2025-01-02'),
(10, '2187235', 'Herman Susilo', 'Laki-laki', '2025-01-02'),
(11, '2176453', 'Ibrahim', 'Laki-laki', '2025-01-02'),
(12, '2167432', 'Endang', 'Perempuan', '2025-01-02'),
(13, '2176490', 'Zul Asril', 'Laki-laki', '2025-01-02'),
(14, '2176092', 'Susilawati', 'Perempuan', '2025-01-02'),
(15, '2167098', 'Juliswar', 'Perempuan', '2025-01-02'),
(16, '2178456', 'Aida Friskayani M', 'Perempuan', '2025-01-02'),
(17, '2178094', 'Iswandi', 'Laki-laki', '2025-01-02'),
(18, '2144678', 'Zahrul Tanjung', 'Laki-laki', '2025-01-02'),
(19, '2154987', 'Dandi Irawan', 'Laki-laki', '2025-01-02'),
(20, '2176543', 'Abdul Hasyim', 'Laki-laki', '2025-01-02'),
(21, '2156789', 'Mesra Siregar', 'Perempuan', '2025-01-02'),
(22, '2134521', 'Kusnadi', 'Laki-laki', '2025-01-02'),
(23, '2143576', 'Binnangsih', 'Perempuan', '2025-01-02'),
(24, '2134567', 'Rusman', 'Laki-laki', '2025-01-02'),
(25, '2143653', 'Nelmiwati', 'Perempuan', '2025-01-02'),
(26, '2123476', 'Argentina Veda', 'Perempuan', '2025-01-02'),
(27, '2134212', 'Yurinaldi', 'Laki-laki', '2025-01-02'),
(28, '2167324', 'Purwati', 'Perempuan', '2025-01-02'),
(29, '2021287', 'Salimawardi', 'Perempuan', '2025-01-02');

--
-- Dumping data untuk tabel `kriteria`
--

INSERT INTO `kriteria` (`id_kriteria`, `kode`, `nama_kriteria`, `bobot`, `ada_pilihan`, `urutan_order`) VALUES
(2, 'C4', 'Target Kerja', 4, 0, 2),
(4, 'C1', 'Komunikasi', 3, 0, 0),
(25, 'C2', 'Kerja Sama', 4, 0, 1),
(26, 'C3', 'Kompetensi Tugas', 5, 0, 1);

--
-- Dumping data untuk tabel `nilai_alternatif`
--

INSERT INTO `nilai_alternatif` (`id_nilai_alternatif`, `id_alternatif`, `id_kriteria`, `nilai`) VALUES
(96, 6, 4, 4),
(97, 6, 25, 5),
(98, 6, 26, 5),
(99, 6, 2, 5),
(100, 7, 4, 3),
(101, 7, 25, 3),
(102, 7, 26, 3),
(103, 7, 2, 3),
(104, 8, 4, 5),
(105, 8, 25, 5),
(106, 8, 26, 5),
(107, 8, 2, 5),
(108, 9, 4, 4),
(109, 9, 25, 5),
(110, 9, 26, 4),
(111, 9, 2, 4),
(112, 10, 4, 4),
(113, 10, 25, 4),
(114, 10, 26, 4),
(115, 10, 2, 4),
(116, 11, 4, 3),
(117, 11, 25, 3),
(118, 11, 26, 3),
(119, 11, 2, 3),
(120, 12, 4, 4),
(121, 12, 25, 4),
(122, 12, 26, 4),
(123, 12, 2, 4),
(124, 13, 4, 5),
(125, 13, 25, 5),
(126, 13, 26, 5),
(127, 13, 2, 5),
(128, 14, 4, 4),
(129, 14, 25, 4),
(130, 14, 26, 4),
(131, 14, 2, 4),
(132, 15, 4, 4),
(133, 15, 25, 4),
(134, 15, 26, 4),
(135, 15, 2, 4),
(136, 16, 4, 4),
(137, 16, 25, 4),
(138, 16, 26, 4),
(139, 16, 2, 4),
(144, 17, 4, 3),
(145, 17, 25, 3),
(146, 17, 26, 3),
(147, 17, 2, 3),
(148, 18, 4, 4),
(149, 18, 25, 4),
(150, 18, 26, 4),
(151, 18, 2, 4),
(152, 19, 4, 5),
(153, 19, 25, 5),
(154, 19, 26, 5),
(155, 19, 2, 5),
(156, 20, 4, 3),
(157, 20, 25, 3),
(158, 20, 26, 3),
(159, 20, 2, 3),
(160, 21, 4, 3),
(161, 21, 25, 3),
(162, 21, 26, 3),
(163, 21, 2, 3),
(164, 22, 4, 4),
(165, 22, 25, 4),
(166, 22, 26, 4),
(167, 22, 2, 4),
(168, 23, 4, 4),
(169, 23, 25, 4),
(170, 23, 26, 4),
(171, 23, 2, 4),
(172, 24, 4, 3),
(173, 24, 25, 3),
(174, 24, 26, 3),
(175, 24, 2, 3),
(176, 25, 4, 4),
(177, 25, 25, 3),
(178, 25, 26, 3),
(179, 25, 2, 4),
(180, 26, 4, 4),
(181, 26, 25, 3),
(182, 26, 26, 3),
(183, 26, 2, 3),
(184, 27, 4, 3),
(185, 27, 25, 4),
(186, 27, 26, 4),
(187, 27, 2, 4),
(188, 28, 4, 4),
(189, 28, 25, 4),
(190, 28, 26, 4),
(191, 28, 2, 4),
(192, 29, 4, 4),
(193, 29, 25, 4),
(194, 29, 26, 4),
(195, 29, 2, 4);

--
-- Dumping data untuk tabel `pv_kriteria`
--

INSERT INTO `pv_kriteria` (`id_kriteria`, `nilai`, `nama_kriteria`, `kode`) VALUES
(60, 0.246429, 'Komunikasi', 'C1'),
(61, 0.296429, 'Kerja Sama', 'C2'),
(62, 0.246429, 'Kompetensi Tugas', 'C3'),
(63, 0.210714, 'Target Kerja', 'C4');

--
-- Dumping data untuk tabel `tb_kriteria`
--

INSERT INTO `tb_kriteria` (`id`, `nama`) VALUES
(60, 'Komunikasi'),
(61, 'Kerja Sama'),
(62, 'Kompetensi Tugas'),
(63, 'Target Kerja');

--
-- Dumping data untuk tabel `user`
--

INSERT INTO `user` (`id_user`, `username`, `password`, `nama`, `email`, `alamat`, `role`) VALUES
(1, 'admin', 'd033e22ae348aeb5660fc2140aec35850c4da997', 'Alif Molino Rizki', 'babygang2jz@gmail.com', 'Dusun Simpang', '1'),
(9, 'Veda', '7110eda4d09e062aa5e4a390b0a572ac0d2c0220', 'Argentina Veda', 'argentinaveda@gmail.com', 'Aia Batumbuak', '2');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
