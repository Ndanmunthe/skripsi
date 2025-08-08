-- phpMyAdmin SQL Dump
-- version 3.3.9
-- http://www.phpmyadmin.net
--
-- Host: 127.0.0.1
-- Generation Time: Dec 15, 2024 at 02:22 AM
-- Server version: 5.5.8
-- PHP Version: 5.3.5

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `mahkota_sport`
--

-- --------------------------------------------------------

--
-- Table structure for table `alat`
--

CREATE TABLE IF NOT EXISTS `alat` (
  `id_alat` varchar(11) NOT NULL,
  `id_kategori` varchar(6) NOT NULL,
  `nama_alat` varchar(100) NOT NULL,
  PRIMARY KEY (`id_alat`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `alat`
--

INSERT INTO `alat` (`id_alat`, `id_kategori`, `nama_alat`) VALUES
('ALT00000001', 'CTG002', 'ALAT OLAHRAGA'),
('ALT00000002', 'CTG003', 'ALAT MUSIK');

-- --------------------------------------------------------

--
-- Table structure for table `bukti_transfer`
--

CREATE TABLE IF NOT EXISTS `bukti_transfer` (
  `id_transfer` varchar(11) NOT NULL,
  `id_order` varchar(11) NOT NULL,
  `nama_bank` varchar(3) NOT NULL,
  `jumlah` double NOT NULL,
  `file` text NOT NULL,
  `tgl` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`id_transfer`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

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
('TRF00000009', 'REF00000011', 'bri', 25000000, '13-12-2024_TRF00000009_REF00000011.jpeg', '2024-12-13 16:07:50');

-- --------------------------------------------------------

--
-- Table structure for table `gudang`
--

CREATE TABLE IF NOT EXISTS `gudang` (
  `id_datagudang` varchar(11) NOT NULL,
  `id_produk` varchar(11) NOT NULL,
  `stok` int(10) NOT NULL,
  `status` int(11) NOT NULL COMMENT '1= masuk, 2=keluar',
  PRIMARY KEY (`id_datagudang`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `gudang`
--


-- --------------------------------------------------------

--
-- Table structure for table `karyawan`
--

CREATE TABLE IF NOT EXISTS `karyawan` (
  `id_karyawan` varchar(11) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `jk` varchar(6) NOT NULL,
  `tmp_lahir` varchar(25) NOT NULL,
  `tgl_lahir` date NOT NULL DEFAULT '0000-00-00',
  `alamat` text NOT NULL,
  `no_telp` varchar(15) NOT NULL,
  `email` varchar(50) NOT NULL,
  `foto` text NOT NULL,
  `tgl_daftar` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`id_karyawan`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `karyawan`
--

INSERT INTO `karyawan` (`id_karyawan`, `nama`, `jk`, `tmp_lahir`, `tgl_lahir`, `alamat`, `no_telp`, `email`, `foto`, `tgl_daftar`) VALUES
('KRY00000001', 'CHIKA JESSICA', 'wanita', 'JAKARTA', '1992-12-12', 'PADANG ', '0812-3456-7890', 'chika.j@gmail.com', 'KRY00000001.jpg', '2017-12-13 16:00:12'),
('KRY00000002', 'ERI YUSMANTO', 'pria', 'UNKNOWN', '1111-11-11', 'unknown', '1111-1111-1111', 'unknown@email.com', 'KRY00000002.jpeg', '2017-12-13 16:19:02'),
('KRY00000003', 'GUDANG', 'pria', 'UNKNOWN', '0000-00-00', 'unknown', '0129-3810-2938', 'unknown@email.com', 'KRY00000003.jpg', '2017-12-13 21:35:43');

-- --------------------------------------------------------

--
-- Table structure for table `kategori_musik`
--

CREATE TABLE IF NOT EXISTS `kategori_musik` (
  `id_kategori_musik` varchar(6) NOT NULL,
  `kategori_musik` varchar(100) NOT NULL,
  PRIMARY KEY (`id_kategori_musik`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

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

CREATE TABLE IF NOT EXISTS `kategori_olahraga` (
  `id_kategori_olahraga` varchar(6) NOT NULL,
  `kategori_olahraga` varchar(100) NOT NULL,
  PRIMARY KEY (`id_kategori_olahraga`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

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
-- Table structure for table `login`
--

CREATE TABLE IF NOT EXISTS `login` (
  `id_user` varchar(11) NOT NULL,
  `username` varchar(32) NOT NULL,
  `password` varchar(32) NOT NULL,
  `level` int(2) NOT NULL,
  `blokir` int(1) NOT NULL,
  PRIMARY KEY (`id_user`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `login`
--

INSERT INTO `login` (`id_user`, `username`, `password`, `level`, `blokir`) VALUES
('KRY00000001', 'sales', 'c50bf605220d34e20e32c74f995e7be0', 3, 0),
('KRY00000002', 'yuto', 'c50bf605220d34e20e32c74f995e7be0', 4, 0),
('KRY00000003', 'gudang', 'c50bf605220d34e20e32c74f995e7be0', 5, 0),
('superadmin', 'admin', '3823552b7a2b839259a831e3b7b349a3', 1, 0),
('U_M00000001', 'pauzan', 'c50bf605220d34e20e32c74f995e7be0', 2, 0),
('U_M00000002', 'kikiarmada', 'c50bf605220d34e20e32c74f995e7be0', 2, 0),
('U_M00000003', 'munthe', 'c50bf605220d34e20e32c74f995e7be0', 2, 0);

-- --------------------------------------------------------

--
-- Table structure for table `member`
--

CREATE TABLE IF NOT EXISTS `member` (
  `id_member` varchar(11) NOT NULL,
  `no_telp` varchar(15) NOT NULL,
  `alamat` text NOT NULL,
  `kota` varchar(50) NOT NULL,
  `pos` varchar(6) NOT NULL,
  `member` varchar(50) NOT NULL,
  `email` varchar(32) NOT NULL,
  `foto_member` text NOT NULL,
  `tgl_daftar` datetime DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`id_member`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `member`
--

INSERT INTO `member` (`id_member`, `no_telp`, `alamat`, `kota`, `pos`, `member`, `email`, `foto_member`, `tgl_daftar`) VALUES
('U_M00000001', '085443433557', 'Maroken', 'Padang', '565667', 'Pauzan Dalimunthe', 'pauzan@gmail.com', 'U_M00000001.jpg', '2024-11-07 08:24:52'),
('U_M00000002', '085443433557', 'Gunung Tua', 'Medan', '565667', 'kiki armada siregar', 'kiki@gmail.com', 'U_M00000002.jpg', '2024-11-08 02:11:54'),
('U_M00000003', '085443433557', 'Simaroken', 'Padang', '565667', 'Hamdani Rahman', 'hamdani@gmail.com', '', '2024-12-13 16:06:49');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE IF NOT EXISTS `messages` (
  `id_message` int(11) NOT NULL AUTO_INCREMENT,
  `sender_id` varchar(11) NOT NULL,
  `receiver_id` varchar(11) NOT NULL,
  `message_text` text NOT NULL,
  `sent_at` datetime DEFAULT NULL,
  `is_read` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id_message`),
  KEY `fk_sender` (`sender_id`),
  KEY `fk_receiver` (`receiver_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=47 ;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id_message`, `sender_id`, `receiver_id`, `message_text`, `sent_at`, `is_read`) VALUES
(13, 'U_M00000002', 'KRY00000002', 'assalamualikum', '2024-12-06 10:01:22', 1),
(14, 'U_M00000002', 'KRY00000002', 'sehat pak', '2024-12-06 10:01:28', 1),
(15, 'KRY00000002', 'U_M00000002', 'iya ada apa', '2024-12-06 10:02:46', 1),
(16, 'U_M00000002', 'KRY00000002', 'pak', '2024-12-06 14:58:51', 1),
(17, 'KRY00000002', 'U_M00000002', 'iya ada apa', '2024-12-06 15:00:21', 1),
(18, 'U_M00000002', 'KRY00000002', 'kurang sehat saya pak', '2024-12-06 21:46:32', 1),
(19, 'U_M00000002', 'KRY00000002', 'kurang sehat saya pak', '2024-12-06 21:47:24', 1),
(20, 'U_M00000002', 'KRY00000002', 'gerge', '2024-12-06 23:07:29', 1),
(21, 'U_M00000002', 'KRY00000002', 'ffwfw', '2024-12-09 01:47:31', 1),
(22, 'U_M00000001', 'KRY00000002', 'assalamualikum pak', '2024-12-13 08:56:38', 1),
(23, 'U_M00000001', 'KRY00000002', 'apa kabar pak', '2024-12-13 08:56:44', 1),
(24, 'U_M00000002', 'KRY00000002', 'pak', '2024-12-13 09:15:59', 1),
(25, 'U_M00000002', 'KRY00000002', 'woii pak', '2024-12-13 09:16:07', 1),
(27, 'KRY00000002', 'U_M00000002', 'apa sih', '2024-12-13 14:44:41', 1),
(28, 'KRY00000002', 'U_M00000002', 'sibuk banget kamu yaa', '2024-12-13 14:45:13', 1),
(29, 'U_M00000003', 'KRY00000002', 'assalamualikum', '2024-12-13 16:44:49', 1),
(30, 'U_M00000003', 'KRY00000002', 'pak', '2024-12-13 16:44:53', 1),
(31, 'U_M00000003', 'KRY00000002', 'SIBUK BANGET BAPAK YAAAAA', '2024-12-13 16:51:43', 1),
(33, 'U_M00000003', 'KRY00000002', 'woii pak apakah anda sehat', '2024-12-14 09:57:24', 1),
(34, 'U_M00000002', 'KRY00000002', 'bapak aja nya yang agak lain', '2024-12-14 11:16:18', 1),
(35, 'U_M00000002', 'KRY00000002', 'tai nya kamu pak', '2024-12-14 11:16:26', 1),
(36, 'KRY00000002', 'U_M00000001', 'alhamdulillah baik', '2024-12-14 16:10:05', 1),
(37, 'KRY00000002', 'U_M00000002', 'kurang ajar kamu yaa', '2024-12-14 16:10:22', 1),
(38, 'KRY00000002', 'U_M00000003', 'biasa lah orang sibuk', '2024-12-14 16:10:40', 1),
(39, 'U_M00000003', 'KRY00000002', 'ewwefwef', '2024-12-15 01:37:53', 1),
(40, 'U_M00000003', 'KRY00000002', 'ewfwefdw', '2024-12-15 01:37:56', 1),
(41, 'U_M00000003', 'KRY00000002', 'wefew', '2024-12-15 01:37:59', 1),
(42, 'U_M00000002', 'KRY00000002', 'maaf pak emosi saya nya', '2024-12-15 02:10:05', 1),
(43, 'U_M00000003', 'KRY00000002', 'wehh sombong bapak yaa tidak balas chat saya', '2024-12-15 02:10:41', 1),
(44, 'U_M00000003', 'KRY00000002', 'kurang ajar bapak yaa', '2024-12-15 02:10:50', 1),
(45, 'U_M00000003', 'KRY00000002', 'mainyook', '2024-12-15 02:10:55', 1),
(46, 'U_M00000001', 'KRY00000002', 'wehh syukur lah pak kalau gitu', '2024-12-15 02:11:26', 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE IF NOT EXISTS `orders` (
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
  `view` varchar(5) NOT NULL,
  PRIMARY KEY (`id_order`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id_order`, `id_member`, `id_transfer`, `id_promo`, `tipe_pembayaran`, `tgl_order`, `tgl_bayar`, `status`, `validasi`, `diskon`, `total`, `view`) VALUES
('REF00000009', 'U_M00000002', 'TRF00000008', '0', 'bni', '2024-12-03 21:38:50', '2024-12-03 21:39:22', 3, '0', 0, 50000, 'AND v'),
('REF00000008', 'U_M00000002', '0', '0', 'cod', '2024-11-15 13:59:10', '2024-11-15 13:59:20', 2, '0', 0, 2500000, 'AND v'),
('REF00000007', 'U_M00000001', 'TRF00000007', '0', 'bri', '2024-11-15 13:51:17', '2024-11-15 13:51:38', 3, '0', 0, 2500000, 'AND v'),
('REF00000005', 'U_M00000001', '0', '0', 'cod', '2024-11-11 16:26:50', '2024-11-11 16:26:57', 2, '0', 0, 50000, 'AND v'),
('REF00000004', 'U_M00000001', 'TRF00000005', '0', 'bri', '2024-11-11 16:26:06', '2024-11-11 16:26:34', 3, 'yes', 0, 50000, 'AND v'),
('REF00000006', 'U_M00000001', 'TRF00000006', '0', 'bri', '2024-11-15 13:39:41', '2024-11-15 13:41:48', 3, 'yes', 0, 5000000, 'AND v'),
('REF00000003', 'U_M00000001', 'TRF00000004', '0', 'bni', '2024-11-07 10:37:05', '2024-11-07 10:37:27', 3, 'yes', 0, 300000, 'AND v'),
('REF00000002', 'U_M00000001', 'TRF00000002', '0', 'bca', '2024-11-07 10:36:06', '2024-11-07 10:36:31', 3, 'yes', 0, 100000, 'AND v'),
('REF00000001', 'U_M00000001', 'TRF00000001', '0', 'bri', '2024-11-07 10:28:42', '2024-11-07 10:29:20', 3, 'yes', 0, 250000, 'AND v'),
('REF00000010', 'U_M00000002', '0', '0', '0', '2024-12-06 21:38:44', '0000-00-00 00:00:00', 1, '0', 0, 2500000, 'AND v'),
('REF00000011', 'U_M00000003', 'TRF00000009', '0', 'bri', '2024-12-13 16:07:16', '2024-12-13 16:07:50', 3, '0', 0, 25000000, 'AND v');

-- --------------------------------------------------------

--
-- Table structure for table `orders_items`
--

CREATE TABLE IF NOT EXISTS `orders_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_order` varchar(11) NOT NULL,
  `id_produk` varchar(11) NOT NULL,
  `jumlah_order` int(5) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=34 ;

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
(26, 'REF00000005', 'PRD00000001', 1),
(25, 'REF00000004', 'PRD00000001', 1),
(23, 'REF00000003', 'PRD00000001', 6),
(22, 'REF00000002', 'PRD00000001', 2),
(21, 'REF00000001', 'PRD00000001', 5);

-- --------------------------------------------------------

--
-- Table structure for table `produk`
--

CREATE TABLE IF NOT EXISTS `produk` (
  `id_produk` varchar(11) NOT NULL,
  `nama_produk` varchar(200) NOT NULL,
  `deskripsi` text NOT NULL,
  `brand` varchar(255) NOT NULL,
  `stok` int(10) NOT NULL,
  `harga` double NOT NULL,
  `id_kategori` varchar(6) NOT NULL,
  `foto_produk` text NOT NULL,
  PRIMARY KEY (`id_produk`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `produk`
--

INSERT INTO `produk` (`id_produk`, `nama_produk`, `deskripsi`, `brand`, `stok`, `harga`, `id_kategori`, `foto_produk`) VALUES
('PRD00000001', 'Suling Recorder Yrs-20', 'Terbuat dari bahan plastik ABS berkualitas tinggi, Yamaha YRS-20 tidak hanya kuat dan tahan lama tetapi juga ramah lingkungan.', 'Yamaha', 184, 50000, 'MSK001', 'Suling_Recorder_Yrs-20.jpg'),
('PRD00000002', 'Sepeda Statis Indoor (indoor Cycling Bike)', 'Sepeda ini dirancang untuk meniru pengalaman bersepeda di luar ruangan, tetapi dapat digunakan di dalam ruangan. Biasanya dilengkapi dengan fitur-fitur seperti pengatur tahanan, layar untuk memantau kecepatan dan jarak, serta sadel dan setang yang dapat disesuaikan. Sepeda statis ini populer digunakan untuk latihan kardio dan membangun kekuatan otot kaki.', 'Merax', 6, 2500000, 'OLG002', 'Sepeda_Statis_Indoor_(indoor_Cycling_Bike).png');

-- --------------------------------------------------------

--
-- Table structure for table `promo`
--

CREATE TABLE IF NOT EXISTS `promo` (
  `id_promo` varchar(11) NOT NULL,
  `judul_promo` varchar(100) NOT NULL,
  `deskripsi` text NOT NULL,
  `kode_promo` varchar(8) NOT NULL,
  `besar_promo` double NOT NULL,
  `min_order` double NOT NULL,
  `mulai_promo` date NOT NULL DEFAULT '0000-00-00',
  `akhir_promo` date NOT NULL DEFAULT '0000-00-00',
  PRIMARY KEY (`id_promo`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `promo`
--


--
-- Constraints for dumped tables
--

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `fk_receiver` FOREIGN KEY (`receiver_id`) REFERENCES `login` (`id_user`),
  ADD CONSTRAINT `fk_sender` FOREIGN KEY (`sender_id`) REFERENCES `login` (`id_user`),
  ADD CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`sender_id`) REFERENCES `login` (`id_user`),
  ADD CONSTRAINT `messages_ibfk_2` FOREIGN KEY (`receiver_id`) REFERENCES `login` (`id_user`);
