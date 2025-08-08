-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 08, 2025 at 11:00 PM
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
(1, 'U_M00000001', 'Pauzan Dalimunthe'),
(4, 'U_M00000004', 'Nabil Maulana');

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
('TRF00000013', 'REF00000015', 'bca', 6000000000, '08-04-2025_TRF00000013_REF00000015.png', '2025-04-09 03:10:20');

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
('U_M00000001', 'pauzan', 'c50bf605220d34e20e32c74f995e7be0', 2, 0),
('U_M00000004', 'nabil', 'c50bf605220d34e20e32c74f995e7be0', 2, 0);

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
('U_M00000001', '085443433557', 'Maroken', 'Padang', '565667', 'Pauzan Dalimunthe', 'pauzan@gmail.com', 'U_M00000001.jpg', '2024-11-07 08:24:52'),
('U_M00000004', '085443433557', 'Padang', 'Padang', '565667', 'Nabil Maulana', 'nabil@gmail.com', '', '2017-04-05 02:49:54');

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
(22, 'U_M00000001', 'KRY00000002', 'assalamualikum pak', '2024-12-13 08:56:38', 1),
(23, 'U_M00000001', 'KRY00000002', 'apa kabar pak', '2024-12-13 08:56:44', 1),
(36, 'KRY00000002', 'U_M00000001', 'alhamdulillah baik', '2024-12-14 16:10:05', 1),
(46, 'U_M00000001', 'KRY00000002', 'wehh syukur lah pak kalau gitu', '2024-12-15 02:11:26', 1),
(49, 'U_M00000001', 'KRY00000002', 'assalamualikum pak', '2025-03-01 06:55:53', 1);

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
('REF00000009', 'U_M00000002', 'TRF00000008', '0', 'bni', '2024-12-03 21:38:50', '2024-12-03 21:39:22', 3, '0', 0, 50000, 'AND v'),
('REF00000008', 'U_M00000002', '0', '0', 'cod', '2024-11-15 13:59:10', '2024-11-15 13:59:20', 2, '0', 0, 2500000, 'AND v'),
('REF00000007', 'U_M00000001', 'TRF00000007', '0', 'bri', '2024-11-15 13:51:17', '2024-11-15 13:51:38', 3, 'yes', 0, 2500000, 'AND v'),
('REF00000014', 'U_M00000001', 'TRF00000012', '0', 'bni', '2025-04-04 23:37:03', '2025-04-05 00:02:44', 3, 'yes', 0, 6500000, 'AND v'),
('REF00000004', 'U_M00000001', 'TRF00000005', '0', 'bri', '2024-11-11 16:26:06', '2024-11-11 16:26:34', 3, 'yes', 0, 50000, 'AND v'),
('REF00000006', 'U_M00000001', 'TRF00000006', '0', 'bri', '2024-11-15 13:39:41', '2024-11-15 13:41:48', 3, 'yes', 0, 5000000, 'AND v'),
('REF00000003', 'U_M00000001', 'TRF00000004', '0', 'bni', '2024-11-07 10:37:05', '2024-11-07 10:37:27', 3, 'yes', 0, 300000, 'AND v'),
('REF00000002', 'U_M00000001', 'TRF00000002', '0', 'bca', '2024-11-07 10:36:06', '2024-11-07 10:36:31', 3, 'yes', 0, 100000, 'AND v'),
('REF00000001', 'U_M00000001', 'TRF00000001', '0', 'bri', '2024-11-07 10:28:42', '2024-11-07 10:29:20', 3, 'yes', 0, 250000, 'AND v'),
('REF00000010', 'U_M00000002', '0', '0', '0', '2024-12-06 21:38:44', '0000-00-00 00:00:00', 1, '0', 0, 2500000, 'AND v'),
('REF00000011', 'U_M00000003', 'TRF00000009', '0', 'bri', '2024-12-13 16:07:16', '2024-12-13 16:07:50', 3, 'yes', 0, 25000000, 'AND v'),
('REF00000012', 'U_M00000003', 'TRF00000010', '0', 'bri', '2025-04-01 02:22:39', '2025-04-01 02:26:43', 3, 'yes', 0, 150000, 'AND v'),
('REF00000013', 'U_M00000006', 'TRF00000011', '0', 'bca', '2025-04-01 02:31:26', '2025-04-01 02:31:51', 3, '0', 0, 15000000, 'AND v'),
('REF00000015', 'U_M00000004', 'TRF00000013', '0', 'bca', '2025-04-09 02:50:35', '2025-04-09 03:10:20', 3, '0', 0, 37500000, 'AND v');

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
(33, 'REF00000011', 'PRD00000002', 10),
(32, 'REF00000010', 'PRD00000002', 1),
(31, 'REF00000009', 'PRD00000001', 1),
(30, 'REF00000008', 'PRD00000002', 1),
(29, 'REF00000007', 'PRD00000002', 1),
(27, 'REF00000006', 'PRD00000002', 2),
(40, 'REF00000014', 'PRD00000004', 3),
(25, 'REF00000004', 'PRD00000001', 1),
(23, 'REF00000003', 'PRD00000001', 6),
(22, 'REF00000002', 'PRD00000001', 2),
(21, 'REF00000001', 'PRD00000001', 5),
(37, 'REF0000012', 'PRD00000001', 5),
(36, 'REF00000000', 'PRD00000001', 5),
(38, 'REF00000012', 'PRD00000001', 3),
(39, 'REF00000013', 'PRD00000002', 6),
(41, 'REF00000014', 'PRD00000003', 10),
(42, 'REF00000015', 'PRD00000004', 10),
(44, 'REF00000015', 'PRD00000003', 50),
(45, 'REF00000015', 'PRD00000002', 3);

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
(354, 1, 1, 153),
(355, 4, 1, 2926),
(357, 1, 2, 7),
(358, 4, 2, 1),
(360, 1, 3, 14700000),
(361, 4, 3, 37500000),
(363, 1, 4, 30),
(364, 4, 4, 63);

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
('PRD00000003', 'Kendang (atau Gendang)', 'Kendang adalah alat musik perkusi tradisional yang digunakan dalam berbagai kesenian di Indonesia, seperti gamelan, wayang, dan jaipongan. Terbuat dari kayu dengan hiasan ukiran khas, serta membran yang biasanya terbuat dari kulit hewan, kendang dimainkan dengan tangan untuk menghasilkan ritme yang khas.', '-', 140, 500000, 'MSK003', 'Kendang_(atau_Gendang).jpg'),
('PRD00000004', 'Flugelhorn', 'Flugelhorn adalah alat musik tiup yang mirip dengan terompet tetapi memiliki bentuk lebih lebar dan menghasilkan suara yang lebih hangat dan lembut. Biasanya digunakan dalam musik jazz, orkestra, dan brass band.', 'Yamaha', 187, 500000, 'MSK001', 'Flugelhorn.jpg');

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
  MODIFY `id_alternatif` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id_message` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT for table `orders_items`
--
ALTER TABLE `orders_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `penilaian_saw`
--
ALTER TABLE `penilaian_saw`
  MODIFY `id_penilaian` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=366;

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
