-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 12, 2026 at 06:05 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_samsat`
--

-- --------------------------------------------------------

--
-- Table structure for table `bukti_pembayaran`
--

CREATE TABLE `bukti_pembayaran` (
  `id_bukti` int(11) NOT NULL,
  `id_pembayaran` int(11) NOT NULL,
  `no_bukti` varchar(30) DEFAULT NULL,
  `tgl_terbit` datetime DEFAULT current_timestamp(),
  `masa_berlaku_stnk` date DEFAULT NULL,
  `file_pdf_path` varchar(255) DEFAULT NULL,
  `dicetak_oleh` varchar(100) DEFAULT NULL,
  `tgl_cetak` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bukti_pembayaran`
--

INSERT INTO `bukti_pembayaran` (`id_bukti`, `id_pembayaran`, `no_bukti`, `tgl_terbit`, `masa_berlaku_stnk`, `file_pdf_path`, `dicetak_oleh`, `tgl_cetak`) VALUES
(1, 1, 'BP001', '2026-06-09 12:41:53', '2027-06-01', NULL, 'Admin Samsat', NULL),
(2, 2, 'BP002', '2026-06-09 12:41:53', '2027-06-02', NULL, 'Admin Samsat', NULL),
(3, 3, 'BP003', '2026-06-09 12:41:53', '2027-06-03', NULL, 'Admin Samsat', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `kendaraan`
--

CREATE TABLE `kendaraan` (
  `id_kendaraan` int(11) NOT NULL,
  `id_wajib_pajak` int(11) NOT NULL,
  `plat_nomor` varchar(12) NOT NULL,
  `merk` varchar(50) DEFAULT NULL,
  `tipe` varchar(50) DEFAULT NULL,
  `tahun_kendaraan` year(4) DEFAULT NULL,
  `no_rangka` varchar(30) DEFAULT NULL,
  `no_mesin` varchar(30) DEFAULT NULL,
  `jenis_kendaraan` enum('Motor','Mobil','Bus','Truk') DEFAULT NULL,
  `cc_mesin` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kendaraan`
--

INSERT INTO `kendaraan` (`id_kendaraan`, `id_wajib_pajak`, `plat_nomor`, `merk`, `tipe`, `tahun_kendaraan`, `no_rangka`, `no_mesin`, `jenis_kendaraan`, `cc_mesin`) VALUES
(1, 1, 'H1234AA', 'Honda', 'Beat', '2022', 'NR001', 'NM001', 'Motor', 110),
(2, 2, 'H1235AB', 'Yamaha', 'NMAX', '2023', 'NR002', 'NM002', 'Motor', 155),
(3, 3, 'H1236AC', 'Honda', 'Vario', '2021', 'NR003', 'NM003', 'Motor', 125),
(4, 4, 'H1237AD', 'Toyota', 'Avanza', '2020', 'NR004', 'NM004', 'Mobil', 1300),
(5, 5, 'H1238AE', 'Daihatsu', 'Xenia', '2022', 'NR005', 'NM005', 'Mobil', 1500),
(6, 6, 'H1239AF', 'Suzuki', 'Carry', '2019', 'NR006', 'NM006', 'Truk', 1500),
(7, 7, 'H1240AG', 'Mitsubishi', 'Canter', '2021', 'NR007', 'NM007', 'Truk', 3900),
(8, 8, 'H1241AH', 'Mercedes', 'OH1526', '2020', 'NR008', 'NM008', 'Bus', 6000),
(9, 9, 'H1242AI', 'Honda', 'PCX', '2024', 'NR009', 'NM009', 'Motor', 160),
(10, 10, 'H1243AJ', 'Toyota', 'Innova', '2023', 'NR010', 'NM010', 'Mobil', 2000),
(17, 9, 'H124ATO', 'HONDA', 'NMAX', '2025', 'NR018', 'NM018', 'Motor', 125),
(18, 1, 'H124ATS', 'YAMAHA', 'ULTIMA', '2026', 'NR019', 'NM019', 'Motor', 125);

-- --------------------------------------------------------

--
-- Table structure for table `metode_pembayaran`
--

CREATE TABLE `metode_pembayaran` (
  `id_metode` int(11) NOT NULL,
  `nama_metode` varchar(50) DEFAULT NULL,
  `tipe` enum('TRANSFER','QRIS','TUNAI') DEFAULT NULL,
  `biaya_layanan` decimal(10,2) DEFAULT NULL,
  `provider` varchar(50) DEFAULT NULL,
  `is_aktif` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `metode_pembayaran`
--

INSERT INTO `metode_pembayaran` (`id_metode`, `nama_metode`, `tipe`, `biaya_layanan`, `provider`, `is_aktif`) VALUES
(1, 'Transfer Bank', 'TRANSFER', 2500.00, 'BCA', 1),
(2, 'QRIS', 'QRIS', 1000.00, 'QRIS Indonesia', 1),
(3, 'Tunai Samsat', 'TUNAI', 0.00, 'SAMSAT', 1);

-- --------------------------------------------------------

--
-- Table structure for table `pajak_kendaraan`
--

CREATE TABLE `pajak_kendaraan` (
  `id_pajak` int(11) NOT NULL,
  `id_kendaraan` int(11) NOT NULL,
  `id_tarif` int(11) NOT NULL,
  `tahun_pajak` year(4) DEFAULT NULL,
  `tgl_jatuh_tempo` date DEFAULT NULL,
  `tgl_bayar_terakhir` date DEFAULT NULL,
  `jumlah_pokok` decimal(12,2) DEFAULT NULL,
  `denda` decimal(12,2) DEFAULT NULL,
  `total_tagihan` decimal(12,2) DEFAULT NULL,
  `status_pajak` enum('BELUM','LUNAS','JATUH_TEMPO') DEFAULT 'BELUM'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pajak_kendaraan`
--

INSERT INTO `pajak_kendaraan` (`id_pajak`, `id_kendaraan`, `id_tarif`, `tahun_pajak`, `tgl_jatuh_tempo`, `tgl_bayar_terakhir`, `jumlah_pokok`, `denda`, `total_tagihan`, `status_pajak`) VALUES
(1, 1, 1, '2026', '2026-06-01', NULL, 300000.00, 0.00, 300000.00, 'BELUM'),
(2, 2, 1, '2026', '2026-06-02', NULL, 350000.00, 0.00, 350000.00, 'BELUM'),
(3, 3, 1, '2026', '2026-06-03', NULL, 325000.00, 0.00, 325000.00, 'BELUM'),
(4, 4, 2, '2026', '2026-06-04', NULL, 1500000.00, 0.00, 1500000.00, 'BELUM'),
(5, 5, 2, '2026', '2026-06-05', NULL, 1600000.00, 0.00, 1600000.00, 'BELUM'),
(6, 6, 4, '2026', '2026-06-06', NULL, 2500000.00, 0.00, 2500000.00, 'BELUM'),
(7, 7, 4, '2026', '2026-06-07', NULL, 3000000.00, 0.00, 3000000.00, 'BELUM'),
(8, 8, 3, '2026', '2026-06-08', NULL, 5000000.00, 0.00, 5000000.00, 'BELUM'),
(9, 9, 1, '2026', '2026-06-09', NULL, 400000.00, 0.00, 400000.00, 'BELUM'),
(10, 10, 2, '2026', '2026-06-10', NULL, 2000000.00, 0.00, 2000000.00, 'BELUM');

-- --------------------------------------------------------

--
-- Table structure for table `pembayaran`
--

CREATE TABLE `pembayaran` (
  `id_pembayaran` int(11) NOT NULL,
  `id_pajak` int(11) NOT NULL,
  `id_metode` int(11) NOT NULL,
  `no_transaksi` varchar(30) DEFAULT NULL,
  `tgl_bayar` datetime DEFAULT current_timestamp(),
  `jumlah_bayar` decimal(12,2) DEFAULT NULL,
  `status_bayar` enum('PENDING','SUKSES','GAGAL') DEFAULT 'PENDING',
  `kode_bayar` varchar(30) DEFAULT NULL,
  `expired_at` datetime DEFAULT NULL,
  `catatan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pembayaran`
--

INSERT INTO `pembayaran` (`id_pembayaran`, `id_pajak`, `id_metode`, `no_transaksi`, `tgl_bayar`, `jumlah_bayar`, `status_bayar`, `kode_bayar`, `expired_at`, `catatan`) VALUES
(1, 1, 1, 'TRX001', '2026-06-09 12:35:56', 300000.00, 'SUKSES', NULL, NULL, NULL),
(2, 2, 2, 'TRX002', '2026-06-09 12:35:56', 350000.00, 'SUKSES', NULL, NULL, NULL),
(3, 3, 3, 'TRX003', '2026-06-09 12:35:56', 325000.00, 'SUKSES', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tarif_pajak`
--

CREATE TABLE `tarif_pajak` (
  `id_tarif` int(11) NOT NULL,
  `jenis_kendaraan` enum('Motor','Mobil','Bus','Truk') DEFAULT NULL,
  `tahun_berlaku` year(4) DEFAULT NULL,
  `persentase_pajak` decimal(5,2) DEFAULT NULL,
  `biaya_admin` decimal(12,2) DEFAULT NULL,
  `biaya_stnk` decimal(12,2) DEFAULT NULL,
  `tarif_denda_per_hari` decimal(8,2) DEFAULT NULL,
  `is_aktif` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tarif_pajak`
--

INSERT INTO `tarif_pajak` (`id_tarif`, `jenis_kendaraan`, `tahun_berlaku`, `persentase_pajak`, `biaya_admin`, `biaya_stnk`, `tarif_denda_per_hari`, `is_aktif`) VALUES
(1, 'Motor', '2026', 2.00, 50000.00, 100000.00, 1000.00, 1),
(2, 'Mobil', '2026', 2.00, 75000.00, 200000.00, 2000.00, 1),
(3, 'Bus', '2026', 2.50, 100000.00, 300000.00, 3000.00, 1),
(4, 'Truk', '2026', 2.50, 100000.00, 300000.00, 3000.00, 1);

-- --------------------------------------------------------

--
-- Table structure for table `wajib_pajak`
--

CREATE TABLE `wajib_pajak` (
  `id_wajib_pajak` int(11) NOT NULL,
  `nik` char(16) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `alamat` text DEFAULT NULL,
  `no_telepon` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `status_aktif` tinyint(1) DEFAULT 1,
  `tgl_daftar` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wajib_pajak`
--

INSERT INTO `wajib_pajak` (`id_wajib_pajak`, `nik`, `nama_lengkap`, `alamat`, `no_telepon`, `email`, `password_hash`, `status_aktif`, `tgl_daftar`) VALUES
(1, '3374010101010001', 'Andi Saputra', 'Jl. Merdeka No. 10, Semarang', '081234567801', 'andi@gmail.com', 'andi123', 1, '2026-06-09 12:29:28'),
(2, '3374010101010002', 'Budi Santoso', 'Jl. Diponegoro No. 15, Kendal', '081234567802', 'budi@gmail.com', 'budi123', 1, '2026-06-09 12:29:28'),
(3, '3374010101010003', 'Citra Lestari', 'Jl. Pemuda No. 20, Demak', '081234567803', 'citra@gmail.com', 'citra123', 1, '2026-06-09 12:29:28'),
(4, '3374010101010004', 'Dewi Anggraini', 'Jl. Sudirman No. 8, Salatiga', '081234567804', 'dewi@gmail.com', 'dewi123', 1, '2026-06-09 12:29:28'),
(5, '3374010101010005', 'Eko Prasetyo', 'Jl. Ahmad Yani No. 12, Magelang', '081234567805', 'eko@gmail.com', 'eko123', 1, '2026-06-09 12:29:28'),
(6, '3374010101010006', 'Fajar Nugroho', 'Jl. Kartini No. 25, Jepara', '081234567806', 'fajar@gmail.com', 'fajar123', 1, '2026-06-09 12:29:28'),
(7, '3374010101010007', 'Gita Permata', 'Jl. Mawar No. 5, Pekalongan', '081234567807', 'gita@gmail.com', 'gita123', 1, '2026-06-09 12:29:28'),
(8, '3374010101010008', 'Hendra Wijaya', 'Jl. Melati No. 30, Tegal', '081234567808', 'hendra@gmail.com', 'hendra123', 1, '2026-06-09 12:29:28'),
(9, '3374010101010009', 'Indah Sari', 'Jl. Anggrek No. 18, Purwokerto', '081234567809', 'indah@gmail.com', 'indah123', 1, '2026-06-09 12:29:28'),
(10, '3374010101010010', 'Joko Susilo', 'Jl. Veteran No. 7, Boyolali', '081234567810', 'joko@gmail.com', 'joko123', 1, '2026-06-09 12:29:28');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bukti_pembayaran`
--
ALTER TABLE `bukti_pembayaran`
  ADD PRIMARY KEY (`id_bukti`),
  ADD UNIQUE KEY `id_pembayaran` (`id_pembayaran`),
  ADD UNIQUE KEY `no_bukti` (`no_bukti`);

--
-- Indexes for table `kendaraan`
--
ALTER TABLE `kendaraan`
  ADD PRIMARY KEY (`id_kendaraan`),
  ADD UNIQUE KEY `plat_nomor` (`plat_nomor`),
  ADD UNIQUE KEY `no_rangka` (`no_rangka`),
  ADD UNIQUE KEY `no_mesin` (`no_mesin`),
  ADD KEY `id_wajib_pajak` (`id_wajib_pajak`);

--
-- Indexes for table `metode_pembayaran`
--
ALTER TABLE `metode_pembayaran`
  ADD PRIMARY KEY (`id_metode`);

--
-- Indexes for table `pajak_kendaraan`
--
ALTER TABLE `pajak_kendaraan`
  ADD PRIMARY KEY (`id_pajak`),
  ADD KEY `id_kendaraan` (`id_kendaraan`),
  ADD KEY `id_tarif` (`id_tarif`);

--
-- Indexes for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`id_pembayaran`),
  ADD UNIQUE KEY `no_transaksi` (`no_transaksi`),
  ADD KEY `id_pajak` (`id_pajak`),
  ADD KEY `id_metode` (`id_metode`);

--
-- Indexes for table `tarif_pajak`
--
ALTER TABLE `tarif_pajak`
  ADD PRIMARY KEY (`id_tarif`);

--
-- Indexes for table `wajib_pajak`
--
ALTER TABLE `wajib_pajak`
  ADD PRIMARY KEY (`id_wajib_pajak`),
  ADD UNIQUE KEY `nik` (`nik`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bukti_pembayaran`
--
ALTER TABLE `bukti_pembayaran`
  MODIFY `id_bukti` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `kendaraan`
--
ALTER TABLE `kendaraan`
  MODIFY `id_kendaraan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `metode_pembayaran`
--
ALTER TABLE `metode_pembayaran`
  MODIFY `id_metode` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pajak_kendaraan`
--
ALTER TABLE `pajak_kendaraan`
  MODIFY `id_pajak` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `pembayaran`
--
ALTER TABLE `pembayaran`
  MODIFY `id_pembayaran` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tarif_pajak`
--
ALTER TABLE `tarif_pajak`
  MODIFY `id_tarif` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `wajib_pajak`
--
ALTER TABLE `wajib_pajak`
  MODIFY `id_wajib_pajak` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bukti_pembayaran`
--
ALTER TABLE `bukti_pembayaran`
  ADD CONSTRAINT `bukti_pembayaran_ibfk_1` FOREIGN KEY (`id_pembayaran`) REFERENCES `pembayaran` (`id_pembayaran`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `kendaraan`
--
ALTER TABLE `kendaraan`
  ADD CONSTRAINT `kendaraan_ibfk_1` FOREIGN KEY (`id_wajib_pajak`) REFERENCES `wajib_pajak` (`id_wajib_pajak`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pajak_kendaraan`
--
ALTER TABLE `pajak_kendaraan`
  ADD CONSTRAINT `pajak_kendaraan_ibfk_1` FOREIGN KEY (`id_kendaraan`) REFERENCES `kendaraan` (`id_kendaraan`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pajak_kendaraan_ibfk_2` FOREIGN KEY (`id_tarif`) REFERENCES `tarif_pajak` (`id_tarif`) ON UPDATE CASCADE;

--
-- Constraints for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `pembayaran_ibfk_1` FOREIGN KEY (`id_pajak`) REFERENCES `pajak_kendaraan` (`id_pajak`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pembayaran_ibfk_2` FOREIGN KEY (`id_metode`) REFERENCES `metode_pembayaran` (`id_metode`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
