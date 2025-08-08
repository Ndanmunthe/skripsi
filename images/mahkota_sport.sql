-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 26, 2025 at 07:24 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mahkota_sport`
--

-- --------------------------------------------------------

--
-- Table structure for table `alat`
--

CREATE TABLE `alat` (
  `id_alat` varchar(11) NOT NULL,
  `id_kategori` varchar(6) NOT NULL,
  `nama_alat` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `alat`
--

INSERT INTO `alat` (`id_alat`, `id_kategori`, `nama_alat`) VALUES
('ALT00000001', 'CTG002', 'ALAT OLAHRAGA'),
('ALT00000002', 'CTG003', 'ALAT MUSIK');

-- --------------------------------------------------------

--
-- Table structure for table `alternatif_saw`
--

CREATE TABLE `alternatif_saw` (
  `id_alternatif` int(11) NOT NULL,
  `id_member` varchar(11) NOT NULL,
  `nama_alternatif` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `alternatif_saw`
--

INSERT INTO `alternatif_saw` (`id_alternatif`, `id_member`, `nama_alternatif`) VALUES
(1, 'U_M00000001', 'Ahmad'),
(2, 'U_M00000002', 'Budi'),
(3, 'U_M00000003', 'Chandra'),
(4, 'U_M00000004', 'Dinda'),
(5, 'U_M00000005', 'Evi'),
(6, 'U_M00000006', 'Farhan'),
(7, 'U_M00000007', 'Galih'),
(8, 'U_M00000008', 'Hana'),
(9, 'U_M00000009', 'Indra'),
(10, 'U_M00000010', 'Joko'),
(11, 'U_M00000011', 'Kiki'),
(12, 'U_M00000012', 'Lia'),
(13, 'U_M00000013', 'Mita'),
(14, 'U_M00000014', 'Nando'),
(15, 'U_M00000015', 'Oki');

-- --------------------------------------------------------

--
-- Table structure for table `bukti_transfer`
--

CREATE TABLE `bukti_transfer` (
  `id_transfer` varchar(11) NOT NULL,
  `id_order` varchar(11) NOT NULL,
  `nama_bank` varchar(3) NOT NULL,
  `jumlah` double NOT NULL,
  `file` text NOT NULL,
  `tgl` datetime NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `bukti_transfer`
--

INSERT INTO `bukti_transfer` (`id_transfer`, `id_order`, `nama_bank`, `jumlah`, `file`, `tgl`) VALUES
('TRF00000001', 'REF00000001', 'bri', 250000, '07-11-2024_TRF00000001_REF00000001.jpeg', '2024-11-07 10:29:20'),
('TRF00000002', 'REF00000002', 'bca', 1000, '07-11-2024_TRF00000002_REF00000002.jpg', '2024-11-07 10:36:31'),
('TRF00000003', 'REF00000003', 'bni', 2, '07-11-2024_TRF00000003_REF00000003.jpg', '2024-11-07 10:37:27'),
('TRF00000004', 'REF00000003', 'bni', 2, '07-11-2024_TRF00000004_REF00000003.jpg', '2024-11-07 10:37:27'),
('TRF00000005', 'REF00000004', 'bri', 200000000, '11-11-2024_TRF00000005_REF00000004.png', '2024-11-11 16:26:34'),
('TRF00000006', 'REF00000006', 'bri', 600000000, '15-11-2024_TRF00000006_REF00000006.png', '2024-11-15 13:41:48'),
('TRF00000007', 'REF00000007', 'bri', 100000000, '15-11-2024_TRF00000007_REF00000007.png', '2024-11-15 13:51:38'),
('TRF00000008', 'REF00000009', 'bni', 200000000, '03-12-2024_TRF00000008_REF00000009.jpeg', '2024-12-03 21:39:22'),
('TRF00000009', 'REF00000011', 'bri', 25000000, '13-12-2024_TRF00000009_REF00000011.jpeg', '2024-12-13 16:07:50'),
('TRF00000010', 'REF00000012', 'bri', 200000000, '31-03-2025_TRF00000010_REF00000012.jpg', '2025-04-01 02:26:43'),
('TRF00000011', 'REF00000013', 'bca', 6000000000, '31-03-2025_TRF00000011_REF00000013.jpg', '2025-04-01 02:31:51'),
('TRF00000012', 'REF00000014', 'bni', 200000000, '04-04-2025_TRF00000012_REF00000014.jpg', '2025-04-05 00:02:44'),
('TRF00000013', 'REF00000015', 'bca', 6000000000, '08-04-2025_TRF00000013_REF00000015.png', '2025-04-09 03:10:20'),
('TRF00000014', 'REF00000001', 'bri', 6000000000, '14-05-2025_TRF00000014_REF00000001.png', '2025-05-14 07:04:48'),
('TRF00000015', 'REF00000002', 'bca', 200000000, '14-05-2025_TRF00000015_REF00000002.png', '2025-05-14 07:28:00');

-- --------------------------------------------------------

--
-- Table structure for table `gudang`
--

CREATE TABLE `gudang` (
  `id_datagudang` varchar(11) NOT NULL,
  `id_produk` varchar(11) NOT NULL,
  `stok` int(10) NOT NULL,
  `status` int(11) NOT NULL COMMENT '1= masuk, 2=keluar'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `karyawan`
--

CREATE TABLE `karyawan` (
  `id_karyawan` varchar(11) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `jk` varchar(6) NOT NULL,
  `tmp_lahir` varchar(25) NOT NULL,
  `tgl_lahir` date NOT NULL DEFAULT '0000-00-00',
  `alamat` text NOT NULL,
  `no_telp` varchar(15) NOT NULL,
  `email` varchar(50) NOT NULL,
  `foto` text NOT NULL,
  `tgl_daftar` datetime NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `karyawan`
--

INSERT INTO `karyawan` (`id_karyawan`, `nama`, `jk`, `tmp_lahir`, `tgl_lahir`, `alamat`, `no_telp`, `email`, `foto`, `tgl_daftar`) VALUES
('KRY00000002', 'MANAJEMEN', 'pria', 'UNKNOWN', '1111-11-11', 'unknown', '1111-1111-1111', 'unknown@email.com', 'KRY00000002.jpeg', '2017-12-13 16:19:02');

-- --------------------------------------------------------

--
-- Table structure for table `kategori_musik`
--

CREATE TABLE `kategori_musik` (
  `id_kategori_musik` varchar(6) NOT NULL,
  `kategori_musik` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `kategori_musik`
--

INSERT INTO `kategori_musik` (`id_kategori_musik`, `kategori_musik`) VALUES
('MSK001', 'ALAT MUSIK TIUP'),
('MSK002', 'ALAT MUSIK PETIK'),
('MSK003', 'ALAT MUSIK PUKUL'),
('MSK004', 'ALAT MUSIK GESEK'),
('MSK005', 'ALAT MUSIK TEKAN'),
('MSK006', 'ALAT MUSIK ELEKTRIK'),
('MSK007', 'AKSESORI ALAT MUSIK');

-- --------------------------------------------------------

--
-- Table structure for table `kategori_olahraga`
--

CREATE TABLE `kategori_olahraga` (
  `id_kategori_olahraga` varchar(6) NOT NULL,
  `kategori_olahraga` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `kategori_olahraga`
--

INSERT INTO `kategori_olahraga` (`id_kategori_olahraga`, `kategori_olahraga`) VALUES
('OLG001', 'LATIHAN KEKUATAN'),
('OLG002', 'LATIHAN KARDIO'),
('OLG003', 'LATIHAN FUNGSIONAL'),
('OLG004', 'PEREGANGAN DAN PEMULIHAN'),
('OLG005', 'AKSESORI OLAHRAGA');

-- --------------------------------------------------------

--
-- Table structure for table `kriteria_saw`
--

CREATE TABLE `kriteria_saw` (
  `id_kriteria` int(10) NOT NULL,
  `nama_kriteria` varchar(50) NOT NULL,
  `bobot` decimal(5,2) NOT NULL,
  `tipe` enum('benefit','cost') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kriteria_saw`
--

INSERT INTO `kriteria_saw` (`id_kriteria`, `nama_kriteria`, `bobot`, `tipe`) VALUES
(1, 'Lama Jadi Pelanggan', 0.35, 'benefit'),
(2, 'Frekuensi Pembelian', 0.30, 'benefit'),
(3, 'Total Pembelian', 0.20, 'benefit'),
(4, 'Jumlah Produk Dibeli', 0.15, 'benefit');

-- --------------------------------------------------------

--
-- Table structure for table `login`
--

CREATE TABLE `login` (
  `id_user` varchar(11) NOT NULL,
  `username` varchar(32) NOT NULL,
  `password` varchar(32) NOT NULL,
  `level` int(2) NOT NULL,
  `blokir` int(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `login`
--

INSERT INTO `login` (`id_user`, `username`, `password`, `level`, `blokir`) VALUES
('KRY00000002', 'manajemen', 'c50bf605220d34e20e32c74f995e7be0', 4, 0),
('superadmin', 'admin', '15e8d4e206d050a4adc9ddbd203bdaf5', 1, 0),
('U_M00000001', 'Ahmad', 'c50bf605220d34e20e32c74f995e7be0', 2, 0),
('U_M00000002', 'Budi', 'c50bf605220d34e20e32c74f995e7be0', 2, 0),
('U_M00000003', 'Chandra', 'c50bf605220d34e20e32c74f995e7be0', 2, 0),
('U_M00000004', 'Dinda', 'c50bf605220d34e20e32c74f995e7be0', 2, 0),
('U_M00000005', 'Evi', 'c50bf605220d34e20e32c74f995e7be0', 2, 0),
('U_M00000006', 'Farhan', 'c50bf605220d34e20e32c74f995e7be0', 2, 0),
('U_M00000007', 'Galih', 'c50bf605220d34e20e32c74f995e7be0', 2, 0),
('U_M00000008', 'Hana', 'c50bf605220d34e20e32c74f995e7be0', 2, 0),
('U_M00000009', 'Indra', 'c50bf605220d34e20e32c74f995e7be0', 2, 0),
('U_M00000010', 'Joko', 'c50bf605220d34e20e32c74f995e7be0', 2, 0),
('U_M00000011', 'Kiki', 'c50bf605220d34e20e32c74f995e7be0', 2, 0),
('U_M00000012', 'Lia', 'c50bf605220d34e20e32c74f995e7be0', 2, 0),
('U_M00000013', 'Mita', 'c50bf605220d34e20e32c74f995e7be0', 2, 0),
('U_M00000014', 'Nando', 'c50bf605220d34e20e32c74f995e7be0', 2, 0),
('U_M00000015', 'Oki', 'c50bf605220d34e20e32c74f995e7be0', 2, 0);

-- --------------------------------------------------------

--
-- Table structure for table `member`
--

CREATE TABLE `member` (
  `id_member` varchar(11) NOT NULL,
  `no_telp` varchar(15) NOT NULL,
  `alamat` text NOT NULL,
  `kota` varchar(50) NOT NULL,
  `pos` varchar(6) NOT NULL,
  `member` varchar(50) NOT NULL,
  `email` varchar(32) NOT NULL,
  `foto_member` text NOT NULL,
  `tgl_daftar` datetime DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `member`
--

INSERT INTO `member` (`id_member`, `no_telp`, `alamat`, `kota`, `pos`, `member`, `email`, `foto_member`, `tgl_daftar`) VALUES
('U_M00000001', '081234567891', 'Jl. Merdeka No.1', 'Padang', '25112', 'Ahmad', 'ahmad@mail.com', 'ahmad.jpg', '2022-03-01 09:00:00'),
('U_M00000002', '081234567892', 'Jl. Proklamasi No.2', 'Padang', '25112', 'Budi', 'budi@mail.com', 'budi.jpg', '2023-03-02 09:10:00'),
('U_M00000003', '081234567893', 'Jl. Andalas No.3', 'Padang', '25113', 'Chandra', 'chandra@mail.com', 'chandra.jpg', '2021-03-03 09:20:00'),
('U_M00000004', '081234567894', 'Jl. Juanda No.4', 'Padang', '25113', 'Dinda', 'dinda@mail.com', 'dinda.jpg', '2024-03-04 09:30:00'),
('U_M00000005', '081234567895', 'Jl. Diponegoro No.5', 'Padang', '25114', 'Evi', 'evi@mail.com', 'evi.jpg', '2023-03-05 09:40:00'),
('U_M00000006', '081234567896', 'Jl. Veteran No.6', 'Padang', '25114', 'Farhan', 'farhan@mail.com', 'farhan.jpg', '2020-03-06 09:50:00'),
('U_M00000007', '081234567897', 'Jl. A. Yani No.7', 'Padang', '25115', 'Galih', 'galih@mail.com', 'galih.jpg', '2023-03-07 10:00:00'),
('U_M00000008', '081234567898', 'Jl. S. Parman No.8', 'Padang', '25115', 'Hana', 'hana@mail.com', 'hana.jpg', '2022-03-08 10:10:00'),
('U_M00000009', '081234567899', 'Jl. Khatib Sulaiman No.9', 'Padang', '25116', 'Indra', 'indra@mail.com', 'indra.jpg', '2021-03-09 10:20:00'),
('U_M00000010', '081234567800', 'Jl. Rasuna Said No.10', 'Padang', '25116', 'Joko', 'joko@mail.com', 'joko.jpg', '2024-03-10 10:30:00'),
('U_M00000011', '081234567801', 'Jl. Imam Bonjol No.11', 'Padang', '25117', 'Kiki', 'kiki@mail.com', 'kiki.jpg', '2022-03-11 10:40:00'),
('U_M00000012', '081234567802', 'Jl. Thamrin No.12', 'Padang', '25117', 'Lia', 'lia@mail.com', 'lia.jpg', '2023-03-12 10:50:00'),
('U_M00000013', '081234567803', 'Jl. Sawahan No.13', 'Padang', '25118', 'Mita', 'mita@mail.com', 'mita.jpg', '2020-03-13 11:00:00'),
('U_M00000014', '081234567804', 'Jl. Dr. Sutomo No.14', 'Padang', '25118', 'Nando', 'nando@mail.com', 'nando.jpg', '2021-03-14 11:10:00'),
('U_M00000015', '081234567805', 'Jl. Air Tawar No.15', 'Padang', '25119', 'Oki', 'oki@mail.com', 'oki.jpg', '2024-03-15 11:20:00');

--
-- Triggers `member`
--
DELIMITER $$
CREATE TRIGGER `after_insert_member` AFTER INSERT ON `member` FOR EACH ROW BEGIN
    INSERT INTO alternatif_saw (id_member, nama_alternatif)
    VALUES (NEW.id_member, NEW.member);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `after_update_member` AFTER UPDATE ON `member` FOR EACH ROW BEGIN
    UPDATE alternatif_saw
    SET nama_alternatif = NEW.member
    WHERE id_member = NEW.id_member;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id_message` int(11) NOT NULL,
  `sender_id` varchar(11) NOT NULL,
  `receiver_id` varchar(11) NOT NULL,
  `message_text` text NOT NULL,
  `sent_at` datetime DEFAULT NULL,
  `is_read` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id_message`, `sender_id`, `receiver_id`, `message_text`, `sent_at`, `is_read`) VALUES
(87, 'KRY00000002', 'U_M00000001', 'wefwefwe', '2025-07-23 01:37:03', 1),
(88, 'superadmin', 'U_M00000001', 'wefwefwe', '2025-07-23 01:39:38', 1),
(89, 'superadmin', 'U_M00000001', 'wefwefwe', '2025-07-23 01:39:52', 1),
(90, 'superadmin', 'U_M00000001', 'wefwefwe', '2025-07-23 01:40:29', 1),
(91, 'U_M00000001', 'KRY00000002', 'apa sih', '2025-07-22 20:42:16', 1),
(92, 'U_M00000001', 'KRY00000002', 'p', '2025-07-22 20:48:20', 1),
(93, 'U_M00000001', 'KRY00000002', 'p', '2025-07-22 20:58:20', 1),
(94, 'U_M00000001', 'KRY00000002', 'assalamualikum', '2025-07-22 20:58:29', 1),
(95, 'superadmin', 'U_M00000001', 'assalamualikum pak', '2025-07-23 02:20:37', 1),
(96, 'superadmin', 'U_M00000001', 'assalamualikum pak', '2025-07-23 02:27:33', 1),
(97, 'superadmin', 'U_M00000001', 'assalamualikum pak', '2025-07-23 02:27:58', 1),
(98, 'superadmin', 'U_M00000001', 'assalamualikum pak', '2025-07-23 02:28:39', 1),
(99, 'U_M00000001', 'KRY00000002', 'waalaikumsalam', '2025-07-22 21:29:23', 1),
(100, 'KRY00000002', 'U_M00000001', 'gerge', '2025-07-23 02:30:05', 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id_order` varchar(11) NOT NULL,
  `id_member` varchar(11) NOT NULL,
  `id_transfer` varchar(11) NOT NULL,
  `id_promo` varchar(11) NOT NULL,
  `tipe_pembayaran` varchar(7) NOT NULL,
  `tgl_order` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `tgl_bayar` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `status` tinyint(4) NOT NULL COMMENT '1=order, 2=bayar, 3=transfer',
  `validasi` varchar(3) NOT NULL,
  `diskon` double NOT NULL,
  `total` double NOT NULL,
  `view` varchar(5) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id_order`, `id_member`, `id_transfer`, `id_promo`, `tipe_pembayaran`, `tgl_order`, `tgl_bayar`, `status`, `validasi`, `diskon`, `total`, `view`) VALUES
('REF00000001', 'U_M00000001', 'TRF00000001', '0', 'bni', '2025-03-01 09:00:00', '2025-03-01 10:00:00', 3, 'yes', 0, 4500000, 'AND v'),
('REF00000002', 'U_M00000002', 'TRF00000002', '0', 'bni', '2025-03-02 09:10:00', '2025-03-02 10:10:00', 3, 'yes', 0, 2800000, 'AND v'),
('REF00000003', 'U_M00000003', 'TRF00000003', '0', 'bca', '2025-03-03 09:20:00', '2025-03-03 10:20:00', 3, 'yes', 0, 6000000, 'AND v'),
('REF00000004', 'U_M00000004', 'TRF00000004', '0', 'bri', '2025-03-04 09:30:00', '2025-03-04 10:30:00', 3, 'yes', 0, 1700000, 'AND v'),
('REF00000005', 'U_M00000005', 'TRF00000005', '0', 'bni', '2025-03-05 09:40:00', '2025-03-05 10:40:00', 3, 'yes', 0, 3200000, 'AND v'),
('REF00000006', 'U_M00000006', 'TRF00000006', '0', 'bri', '2025-03-06 09:50:00', '2025-03-06 10:50:00', 3, 'yes', 0, 7500000, 'AND v'),
('REF00000007', 'U_M00000007', 'TRF00000007', '0', 'bca', '2025-03-07 10:00:00', '2025-03-07 11:00:00', 3, 'yes', 0, 2500000, 'AND v'),
('REF00000008', 'U_M00000008', 'TRF00000008', '0', 'bni', '2025-03-08 10:10:00', '2025-03-08 11:10:00', 3, 'yes', 0, 4000000, 'AND v'),
('REF00000009', 'U_M00000009', 'TRF00000009', '0', 'bni', '2025-03-09 10:20:00', '2025-03-09 11:20:00', 3, 'yes', 0, 5600000, 'AND v'),
('REF00000010', 'U_M00000010', 'TRF00000010', '0', 'bca', '2025-03-10 10:30:00', '2025-03-10 11:30:00', 3, 'yes', 0, 1800000, 'AND v'),
('REF00000011', 'U_M00000011', 'TRF00000011', '0', 'bri', '2025-03-11 10:40:00', '2025-03-11 11:40:00', 3, 'yes', 0, 3900000, 'AND v'),
('REF00000012', 'U_M00000012', 'TRF00000012', '0', 'bni', '2025-03-12 10:50:00', '2025-03-12 11:50:00', 3, 'yes', 0, 3600000, 'AND v'),
('REF00000013', 'U_M00000013', 'TRF00000013', '0', 'bca', '2025-03-13 11:00:00', '2025-03-13 12:00:00', 3, 'yes', 0, 8200000, 'AND v'),
('REF00000014', 'U_M00000014', 'TRF00000014', '0', 'bca', '2025-03-14 11:10:00', '2025-03-14 12:10:00', 3, 'yes', 0, 6300000, 'AND v'),
('REF00000015', 'U_M00000015', 'TRF00000015', '0', 'bni', '2025-03-15 11:20:00', '2025-03-15 12:20:00', 3, 'yes', 0, 2000000, 'AND v'),
('REF00000016', 'U_M00000001', 'TRF00000016', '0', 'bni', '2025-03-01 09:00:00', '2025-03-01 10:00:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000017', 'U_M00000001', 'TRF00000017', '0', 'bni', '2025-03-01 09:00:00', '2025-03-01 10:00:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000018', 'U_M00000001', 'TRF00000018', '0', 'bni', '2025-03-01 09:00:00', '2025-03-01 10:00:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000019', 'U_M00000001', 'TRF00000019', '0', 'bni', '2025-03-01 09:00:00', '2025-03-01 10:00:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000020', 'U_M00000002', 'TRF00000020', '0', 'bni', '2025-03-02 09:10:00', '2025-03-02 10:10:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000021', 'U_M00000002', 'TRF00000021', '0', 'bni', '2025-03-02 09:10:00', '2025-03-02 10:10:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000022', 'U_M00000003', 'TRF00000022', '0', 'bca', '2025-03-03 09:20:00', '2025-03-03 10:20:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000023', 'U_M00000003', 'TRF00000023', '0', 'bca', '2025-03-03 09:20:00', '2025-03-03 10:20:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000024', 'U_M00000003', 'TRF00000024', '0', 'bca', '2025-03-03 09:20:00', '2025-03-03 10:20:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000025', 'U_M00000004', 'TRF00000025', '0', 'bri', '2025-03-04 09:30:00', '2025-03-04 10:30:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000026', 'U_M00000005', 'TRF00000026', '0', 'bni', '2025-03-05 09:40:00', '2025-03-05 10:40:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000027', 'U_M00000005', 'TRF00000027', '0', 'bni', '2025-03-05 09:40:00', '2025-03-05 10:40:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000028', 'U_M00000005', 'TRF00000028', '0', 'bni', '2025-03-05 09:40:00', '2025-03-05 10:40:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000029', 'U_M00000006', 'TRF00000029', '0', 'bri', '2025-03-06 09:50:00', '2025-03-06 10:50:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000030', 'U_M00000006', 'TRF00000030', '0', 'bri', '2025-03-06 09:50:00', '2025-03-06 10:50:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000031', 'U_M00000006', 'TRF00000031', '0', 'bri', '2025-03-06 09:50:00', '2025-03-06 10:50:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000032', 'U_M00000006', 'TRF00000032', '0', 'bri', '2025-03-06 09:50:00', '2025-03-06 10:50:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000033', 'U_M00000006', 'TRF00000033', '0', 'bri', '2025-03-06 09:50:00', '2025-03-06 10:50:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000035', 'U_M00000007', 'TRF00000035', '0', 'bca', '2025-03-07 10:00:00', '2025-03-07 11:00:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000036', 'U_M00000007', 'TRF00000036', '0', 'bca', '2025-03-07 10:00:00', '2025-03-07 11:00:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000037', 'U_M00000008', 'TRF00000037', '0', 'bni', '2025-03-08 10:10:00', '2025-03-08 11:10:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000038', 'U_M00000008', 'TRF00000038', '0', 'bni', '2025-03-08 10:10:00', '2025-03-08 11:10:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000039', 'U_M00000008', 'TRF00000039', '0', 'bni', '2025-03-08 10:10:00', '2025-03-08 11:10:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000040', 'U_M00000009', 'TRF00000040', '0', 'bni', '2025-03-09 10:20:00', '2025-03-09 11:20:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000041', 'U_M00000009', 'TRF00000041', '0', 'bni', '2025-03-09 10:20:00', '2025-03-09 11:20:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000042', 'U_M00000009', 'TRF00000042', '0', 'bni', '2025-03-09 10:20:00', '2025-03-09 11:20:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000043', 'U_M00000009', 'TRF00000043', '0', 'bni', '2025-03-09 10:20:00', '2025-03-09 11:20:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000044', 'U_M00000010', 'TRF00000044', '0', 'bca', '2025-03-10 10:30:00', '2025-03-10 11:30:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000045', 'U_M00000011', 'TRF00000045', '0', 'bri', '2025-03-11 10:40:00', '2025-03-11 11:40:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000046', 'U_M00000011', 'TRF00000046', '0', 'bri', '2025-03-11 10:40:00', '2025-03-11 11:40:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000047', 'U_M00000012', 'TRF00000047', '0', 'bni', '2025-03-12 10:50:00', '2025-03-12 11:50:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000048', 'U_M00000012', 'TRF00000048', '0', 'bni', '2025-03-12 10:50:00', '2025-03-12 11:50:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000049', 'U_M00000012', 'TRF00000049', '0', 'bni', '2025-03-12 10:50:00', '2025-03-12 11:50:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000050', 'U_M00000013', 'TRF00000050', '0', 'bca', '2025-03-13 11:00:00', '2025-03-13 12:00:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000051', 'U_M00000013', 'TRF00000051', '0', 'bca', '2025-03-13 11:00:00', '2025-03-13 12:00:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000052', 'U_M00000013', 'TRF00000052', '0', 'bca', '2025-03-13 11:00:00', '2025-03-13 12:00:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000053', 'U_M00000013', 'TRF00000053', '0', 'bca', '2025-03-13 11:00:00', '2025-03-13 12:00:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000054', 'U_M00000013', 'TRF00000054', '0', 'bca', '2025-03-13 11:00:00', '2025-03-13 12:00:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000055', 'U_M00000014', 'TRF00000055', '0', 'bca', '2025-03-14 11:10:00', '2025-03-14 12:10:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000056', 'U_M00000014', 'TRF00000056', '0', 'bca', '2025-03-14 11:10:00', '2025-03-14 12:10:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000057', 'U_M00000014', 'TRF00000057', '0', 'bca', '2025-03-14 11:10:00', '2025-03-14 12:10:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000058', 'U_M00000014', 'TRF00000058', '0', 'bca', '2025-03-14 11:10:00', '2025-03-14 12:10:00', 3, 'yes', 0, 0, 'AND v'),
('REF00000059', 'U_M00000015', 'TRF00000059', '0', 'bni', '2025-03-15 11:20:00', '2025-03-15 12:20:00', 3, 'yes', 0, 0, 'AND v');

-- --------------------------------------------------------

--
-- Table structure for table `orders_items`
--

CREATE TABLE `orders_items` (
  `id` int(11) NOT NULL,
  `id_order` varchar(11) NOT NULL,
  `id_produk` varchar(11) NOT NULL,
  `jumlah_order` int(5) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `orders_items`
--

INSERT INTO `orders_items` (`id`, `id_order`, `id_produk`, `jumlah_order`) VALUES
(1, 'REF00000001', 'PRD00000004', 25),
(2, 'REF00000002', 'PRD00000002', 18),
(3, 'REF00000003', 'PRD00000001', 30),
(4, 'REF00000004', 'PRD00000002', 12),
(5, 'REF00000005', 'PRD00000002', 20),
(6, 'REF00000006', 'PRD00000003', 35),
(7, 'REF00000007', 'PRD00000001', 15),
(8, 'REF00000008', 'PRD00000003', 22),
(9, 'REF00000009', 'PRD00000003', 28),
(10, 'REF00000010', 'PRD00000004', 14),
(11, 'REF00000011', 'PRD00000004', 21),
(12, 'REF00000012', 'PRD00000002', 19),
(13, 'REF00000013', 'PRD00000004', 38),
(14, 'REF00000014', 'PRD00000001', 29),
(15, 'REF00000015', 'PRD00000003', 13);

-- --------------------------------------------------------

--
-- Table structure for table `penilaian_saw`
--

CREATE TABLE `penilaian_saw` (
  `id_penilaian` int(11) NOT NULL,
  `id_alternatif` int(11) NOT NULL,
  `id_kriteria` int(11) NOT NULL,
  `nilai` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `penilaian_saw`
--

INSERT INTO `penilaian_saw` (`id_penilaian`, `id_alternatif`, `id_kriteria`, `nilai`) VALUES
(1801, 1, 1, 3),
(1802, 2, 1, 2),
(1803, 3, 1, 4),
(1804, 4, 1, 1),
(1805, 5, 1, 2),
(1806, 6, 1, 5),
(1807, 7, 1, 2),
(1808, 8, 1, 3),
(1809, 9, 1, 4),
(1810, 10, 1, 1),
(1811, 11, 1, 3),
(1812, 12, 1, 2),
(1813, 13, 1, 5),
(1814, 14, 1, 4),
(1815, 15, 1, 1),
(1816, 1, 2, 5),
(1817, 2, 2, 3),
(1818, 3, 2, 4),
(1819, 4, 2, 2),
(1820, 5, 2, 4),
(1821, 6, 2, 6),
(1822, 7, 2, 3),
(1823, 8, 2, 4),
(1824, 9, 2, 5),
(1825, 10, 2, 2),
(1826, 11, 2, 3),
(1827, 12, 2, 4),
(1828, 13, 2, 6),
(1829, 14, 2, 5),
(1830, 15, 2, 2),
(1831, 1, 3, 4500000),
(1832, 2, 3, 2800000),
(1833, 3, 3, 6000000),
(1834, 4, 3, 1700000),
(1835, 5, 3, 3200000),
(1836, 6, 3, 7500000),
(1837, 7, 3, 2500000),
(1838, 8, 3, 4000000),
(1839, 9, 3, 5600000),
(1840, 10, 3, 1800000),
(1841, 11, 3, 3900000),
(1842, 12, 3, 3600000),
(1843, 13, 3, 8200000),
(1844, 14, 3, 6300000),
(1845, 15, 3, 2000000),
(1846, 1, 4, 25),
(1847, 2, 4, 18),
(1848, 3, 4, 30),
(1849, 4, 4, 12),
(1850, 5, 4, 20),
(1851, 6, 4, 35),
(1852, 7, 4, 15),
(1853, 8, 4, 22),
(1854, 9, 4, 28),
(1855, 10, 4, 14),
(1856, 11, 4, 21),
(1857, 12, 4, 19),
(1858, 13, 4, 38),
(1859, 14, 4, 29),
(1860, 15, 4, 13);

-- --------------------------------------------------------

--
-- Table structure for table `produk`
--

CREATE TABLE `produk` (
  `id_produk` varchar(11) NOT NULL,
  `nama_produk` varchar(200) NOT NULL,
  `deskripsi` text NOT NULL,
  `brand` varchar(255) NOT NULL,
  `stok` int(10) NOT NULL,
  `harga` double NOT NULL,
  `id_kategori` varchar(6) NOT NULL,
  `foto_produk` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `produk`
--

INSERT INTO `produk` (`id_produk`, `nama_produk`, `deskripsi`, `brand`, `stok`, `harga`, `id_kategori`, `foto_produk`) VALUES
('PRD00000001', 'Suling Recorder Yrs-20', 'Terbuat dari bahan plastik ABS berkualitas tinggi, Yamaha YRS-20 tidak hanya kuat dan tahan lama tetapi juga ramah lingkungan.', 'Yamaha', 168, 50000, 'MSK001', 'Suling_Recorder_Yrs-20.jpg'),
('PRD00000002', 'Sepeda Statis Indoor (indoor Cycling Bike)', 'Sepeda ini dirancang untuk meniru pengalaman bersepeda di luar ruangan, tetapi dapat digunakan di dalam ruangan. Biasanya dilengkapi dengan fitur-fitur seperti pengatur tahanan, layar untuk memantau kecepatan dan jarak, serta sadel dan setang yang dapat disesuaikan. Sepeda statis ini populer digunakan untuk latihan kardio dan membangun kekuatan otot kaki.', 'Merax', 97, 2500000, 'OLG002', 'Sepeda_Statis_Indoor_(indoor_Cycling_Bike).png'),
('PRD00000003', 'Kendang (atau Gendang)', 'Kendang adalah alat musik perkusi tradisional yang digunakan dalam berbagai kesenian di Indonesia, seperti gamelan, wayang, dan jaipongan. Terbuat dari kayu dengan hiasan ukiran khas, serta membran yang biasanya terbuat dari kulit hewan, kendang dimainkan dengan tangan untuk menghasilkan ritme yang khas.', '-', 110, 500000, 'MSK003', 'Kendang_(atau_Gendang).jpg'),
('PRD00000004', 'Flugelhorn', 'Flugelhorn adalah alat musik tiup yang mirip dengan terompet tetapi memiliki bentuk lebih lebar dan menghasilkan suara yang lebih hangat dan lembut. Biasanya digunakan dalam musik jazz, orkestra, dan brass band.', 'Yamaha', 167, 500000, 'MSK001', 'Flugelhorn.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `promo`
--

CREATE TABLE `promo` (
  `id_promo` varchar(11) NOT NULL,
  `judul_promo` varchar(100) NOT NULL,
  `deskripsi` text NOT NULL,
  `kode_promo` varchar(8) NOT NULL,
  `besar_promo` double NOT NULL,
  `min_order` double NOT NULL,
  `mulai_promo` date NOT NULL DEFAULT '0000-00-00',
  `akhir_promo` date NOT NULL DEFAULT '0000-00-00'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `alat`
--
ALTER TABLE `alat`
  ADD PRIMARY KEY (`id_alat`);

--
-- Indexes for table `alternatif_saw`
--
ALTER TABLE `alternatif_saw`
  ADD PRIMARY KEY (`id_alternatif`),
  ADD KEY `fk_member_alternatif` (`id_member`);

--
-- Indexes for table `bukti_transfer`
--
ALTER TABLE `bukti_transfer`
  ADD PRIMARY KEY (`id_transfer`);

--
-- Indexes for table `gudang`
--
ALTER TABLE `gudang`
  ADD PRIMARY KEY (`id_datagudang`);

--
-- Indexes for table `karyawan`
--
ALTER TABLE `karyawan`
  ADD PRIMARY KEY (`id_karyawan`);

--
-- Indexes for table `kategori_musik`
--
ALTER TABLE `kategori_musik`
  ADD PRIMARY KEY (`id_kategori_musik`);

--
-- Indexes for table `kategori_olahraga`
--
ALTER TABLE `kategori_olahraga`
  ADD PRIMARY KEY (`id_kategori_olahraga`);

--
-- Indexes for table `kriteria_saw`
--
ALTER TABLE `kriteria_saw`
  ADD PRIMARY KEY (`id_kriteria`);

--
-- Indexes for table `login`
--
ALTER TABLE `login`
  ADD PRIMARY KEY (`id_user`);

--
-- Indexes for table `member`
--
ALTER TABLE `member`
  ADD PRIMARY KEY (`id_member`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id_message`),
  ADD KEY `fk_sender` (`sender_id`),
  ADD KEY `fk_receiver` (`receiver_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id_order`);

--
-- Indexes for table `orders_items`
--
ALTER TABLE `orders_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `penilaian_saw`
--
ALTER TABLE `penilaian_saw`
  ADD PRIMARY KEY (`id_penilaian`),
  ADD KEY `id_alternatif` (`id_alternatif`),
  ADD KEY `id_kriteria` (`id_kriteria`);

--
-- Indexes for table `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id_produk`);

--
-- Indexes for table `promo`
--
ALTER TABLE `promo`
  ADD PRIMARY KEY (`id_promo`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `alternatif_saw`
--
ALTER TABLE `alternatif_saw`
  MODIFY `id_alternatif` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id_message` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `orders_items`
--
ALTER TABLE `orders_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `penilaian_saw`
--
ALTER TABLE `penilaian_saw`
  MODIFY `id_penilaian` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1861;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `alternatif_saw`
--
ALTER TABLE `alternatif_saw`
  ADD CONSTRAINT `fk_member_alternatif` FOREIGN KEY (`id_member`) REFERENCES `member` (`id_member`) ON DELETE CASCADE;

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `fk_receiver` FOREIGN KEY (`receiver_id`) REFERENCES `login` (`id_user`),
  ADD CONSTRAINT `fk_sender` FOREIGN KEY (`sender_id`) REFERENCES `login` (`id_user`),
  ADD CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`sender_id`) REFERENCES `login` (`id_user`),
  ADD CONSTRAINT `messages_ibfk_2` FOREIGN KEY (`receiver_id`) REFERENCES `login` (`id_user`);

--
-- Constraints for table `penilaian_saw`
--
ALTER TABLE `penilaian_saw`
  ADD CONSTRAINT `penilaian_saw_ibfk_1` FOREIGN KEY (`id_alternatif`) REFERENCES `alternatif_saw` (`id_alternatif`) ON DELETE CASCADE,
  ADD CONSTRAINT `penilaian_saw_ibfk_2` FOREIGN KEY (`id_kriteria`) REFERENCES `kriteria_saw` (`id_kriteria`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
