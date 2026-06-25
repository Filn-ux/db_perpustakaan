-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 25, 2026 at 06:03 AM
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
-- Database: `db_perpustakaan`
--

-- --------------------------------------------------------

--
-- Table structure for table `anggota`
--

CREATE TABLE `anggota` (
  `ID_Anggota` varchar(10) NOT NULL,
  `Nama_Anggota` varchar(100) NOT NULL,
  `No_Identitas` varchar(20) NOT NULL,
  `Alamat` text DEFAULT NULL,
  `No_Telepon` varchar(15) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `Tgl_Daftar` date DEFAULT NULL,
  `Tgl_Kedaluwarsa` date DEFAULT NULL,
  `Status_Keanggotaan` enum('aktif','nonaktif','kedaluwarsa') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `anggota`
--

INSERT INTO `anggota` (`ID_Anggota`, `Nama_Anggota`, `No_Identitas`, `Alamat`, `No_Telepon`, `Email`, `Tgl_Daftar`, `Tgl_Kedaluwarsa`, `Status_Keanggotaan`) VALUES
('ANG001', 'Budi Santoso', '12345001', 'Jl. Merdeka No.1', '0899999999', 'budi_new@mail.com', '2024-01-10', '2025-01-10', 'aktif'),
('ANG002', 'Siti Rahayu', '12345002', 'Jl. Perubahan No.99', '0811111112', 'siti@mail.com', '2024-02-15', '2025-02-15', 'aktif'),
('ANG003', 'Ahmad Fauzan', '12345003', 'Jl. Melati No.3', '0811111113', 'ahmad@mail.com', '2024-03-20', '2025-03-20', 'aktif'),
('ANG004', 'Rina Marlina', '12345004', 'Jl. Anggrek No.4', '0811111114', 'rina@mail.com', '2024-04-25', '2025-04-25', 'aktif'),
('ANG007', 'Gilang Dirga', '12345007', 'Jl. Bintang No.7', '0811111117', 'gilang@mail.com', '2024-06-18', '2025-06-18', 'aktif'),
('ANG008', 'Hana Saraswati', '12345008', 'Jl. Matahari No.8', '0811111118', 'hana@mail.com', '2024-07-22', '2025-07-22', 'aktif'),
('ANG009', 'Ilham Ramadhan', '12345009', 'Jl. Komet No.9', '0811111119', 'ilham@mail.com', '2024-08-30', '2025-08-30', 'aktif'),
('ANG010', 'Kiki Fatmala', '12345010', 'Jl. Planet No.10', '0811111120', 'kiki@mail.com', '2024-09-05', '2025-09-05', 'aktif');

-- --------------------------------------------------------

--
-- Table structure for table `buku`
--

CREATE TABLE `buku` (
  `ID_Buku` varchar(10) NOT NULL,
  `ISBN` varchar(20) DEFAULT NULL,
  `Judul_Buku` varchar(255) NOT NULL,
  `Pengarang` varchar(150) DEFAULT NULL,
  `Penerbit` varchar(100) DEFAULT NULL,
  `Tahun_Terbit` year(4) DEFAULT NULL,
  `ID_Kategori` varchar(10) DEFAULT NULL,
  `Jumlah_Eksemplar` int(11) DEFAULT NULL,
  `Stok_Tersedia` int(11) DEFAULT NULL,
  `Lokasi_Rak` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `buku`
--

INSERT INTO `buku` (`ID_Buku`, `ISBN`, `Judul_Buku`, `Pengarang`, `Penerbit`, `Tahun_Terbit`, `ID_Kategori`, `Jumlah_Eksemplar`, `Stok_Tersedia`, `Lokasi_Rak`) VALUES
('BUK001', '978-602-01', 'Pemrograman Dasar', 'Eko Indrajit', 'Informatika', '2021', 'KTG001', 5, 5, 'A1-01'),
('BUK002', '978-602-02', 'Mengenal Laut Dalam', 'Susi Pudjiastuti', 'Erlangga', '2020', 'KTG002', 3, 2, 'A2-01'),
('BUK003', '978-602-03', 'Basis Data Terapan', 'Abdul Kadir', 'Andi Publisher', '2023', 'KTG001', 4, 3, 'A1-03'),
('BUK004', '978-602-04', 'Jaringan Komputer', 'Onno W. Purbo', 'Informatika', '2022', 'KTG001', 6, 6, 'A1-04'),
('BUK005', '978-602-05', 'Sistem Operasi', 'Hariyanto', 'Informatika Revisi', '2018', 'KTG001', 2, 1, 'A1-05'),
('BUK006', '978-602-06', 'Motivasi Hidup', 'Mario Teguh', 'Gramedia', '2017', 'KTG007', 3, 3, 'C1-01'),
('BUK007', '978-602-07', 'Pengantar Akuntansi', 'Haryono Jusup', 'YKPN', '2020', 'KTG006', 4, 4, 'D1-01'),
('BUK008', '978-602-08', 'Sejarah Nasional', 'Nugroho Notosusanto', 'Balai Pustaka', '2015', 'KTG004', 5, 5, 'E1-01'),
('BUK009', '978-602-09', 'Fisika Kuantum', 'Yohanes Surya', 'Kandel', '2021', 'KTG005', 2, 2, 'F1-01'),
('BUK010', '978-602-10', 'Hukum Dagang', 'CST Kansil', 'Pradnya Paramita', '2019', 'KTG009', 3, 3, 'G1-01');

-- --------------------------------------------------------

--
-- Table structure for table `denda`
--

CREATE TABLE `denda` (
  `ID_Denda` varchar(15) NOT NULL,
  `ID_Detail` int(11) DEFAULT NULL,
  `Jumlah_Hari_Terlambat` int(11) DEFAULT NULL,
  `Tarif_Per_Hari` decimal(10,2) DEFAULT NULL,
  `Subtotal_Denda` decimal(10,2) DEFAULT NULL,
  `Status_Denda` enum('belum_bayar','lunas') DEFAULT NULL,
  `Tgl_Pembayaran` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `denda`
--

INSERT INTO `denda` (`ID_Denda`, `ID_Detail`, `Jumlah_Hari_Terlambat`, `Tarif_Per_Hari`, `Subtotal_Denda`, `Status_Denda`, `Tgl_Pembayaran`) VALUES
('D001', 2, 2, 1000.00, 2500.00, 'lunas', '2025-03-10'),
('D002', 5, 3, 1000.00, 3000.00, 'lunas', '2025-03-16'),
('D007', 3, 5, 2000.00, 5000.00, 'belum_bayar', NULL),
('D008', 8, 1, 1000.00, 1000.00, 'lunas', '2025-03-20');

-- --------------------------------------------------------

--
-- Table structure for table `detail_peminjaman`
--

CREATE TABLE `detail_peminjaman` (
  `ID_Detail` int(11) NOT NULL,
  `ID_Peminjaman` varchar(15) DEFAULT NULL,
  `ID_Buku` varchar(10) DEFAULT NULL,
  `Kondisi_Saat_Pinjam` enum('baik','rusak_ringan','rusak_berat') DEFAULT NULL,
  `Kondisi_Saat_Kembali` enum('baik','rusak_ringan','rusak_berat') DEFAULT NULL,
  `Tgl_Kembali_Aktual` date DEFAULT NULL,
  `Status_Peminjaman` enum('dipinjam','dikembalikan','terlambat') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `detail_peminjaman`
--

INSERT INTO `detail_peminjaman` (`ID_Detail`, `ID_Peminjaman`, `ID_Buku`, `Kondisi_Saat_Pinjam`, `Kondisi_Saat_Kembali`, `Tgl_Kembali_Aktual`, `Status_Peminjaman`) VALUES
(1, 'PIN001', 'BUK001', 'baik', 'baik', '2025-03-07', 'dikembalikan'),
(2, 'PIN001', 'BUK002', 'baik', 'baik', '2025-03-10', 'terlambat'),
(3, 'PIN002', 'BUK003', 'baik', NULL, '2025-03-09', 'dikembalikan'),
(4, 'PIN002', 'BUK004', 'baik', 'rusak_ringan', '2025-03-08', 'dikembalikan'),
(5, 'PIN003', 'BUK005', 'baik', 'rusak_ringan', '2025-03-15', 'terlambat'),
(6, 'PIN003', 'BUK006', 'baik', 'baik', '2025-03-11', 'dikembalikan'),
(7, 'PIN004', 'BUK007', 'baik', 'baik', '2025-03-12', 'dikembalikan'),
(8, 'PIN005', 'BUK008', 'baik', NULL, NULL, 'terlambat'),
(9, 'PIN006', 'BUK009', 'baik', NULL, '2025-03-20', 'dipinjam'),
(10, 'PIN007', 'BUK010', 'baik', NULL, NULL, 'dipinjam');

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `ID_Kategori` varchar(10) NOT NULL,
  `Nama_Kategori` varchar(100) NOT NULL,
  `Deskripsi_Kategori` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`ID_Kategori`, `Nama_Kategori`, `Deskripsi_Kategori`) VALUES
('KTG001', 'Ilmu Teknologi', 'Buku seputar ilmu komputer dan teknologi informasi'),
('KTG002', 'Pendidikan', 'Buku referensi pembelajaran akademik'),
('KTG004', 'Sejarah', 'Buku rekam jejak peristiwa masa lalu'),
('KTG005', 'Sains dan Alam', 'Buku pengetahuan alam dan fisika'),
('KTG006', 'Ekonomi Kreatif', 'Buku mengenai bisnis, keuangan, dan manajemen'),
('KTG007', 'Psikologi', 'Buku perilaku dan ilmu mental manusia'),
('KTG009', 'Hukum', 'Buku Hukum & Tata Negara');

-- --------------------------------------------------------

--
-- Table structure for table `peminjaman`
--

CREATE TABLE `peminjaman` (
  `ID_Peminjaman` varchar(15) NOT NULL,
  `ID_Anggota` varchar(10) DEFAULT NULL,
  `ID_Petugas` varchar(10) DEFAULT NULL,
  `Tgl_Pinjam` date DEFAULT NULL,
  `Tgl_Jatuh_Tempo` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `peminjaman`
--

INSERT INTO `peminjaman` (`ID_Peminjaman`, `ID_Anggota`, `ID_Petugas`, `Tgl_Pinjam`, `Tgl_Jatuh_Tempo`) VALUES
('PIN001', 'ANG001', 'PTG001', '2025-03-02', '2025-03-08'),
('PIN002', 'ANG002', 'PTG001', '2025-03-02', '2025-03-09'),
('PIN003', 'ANG003', 'PTG002', '2025-03-05', '2025-03-15'),
('PIN004', 'ANG004', 'PTG003', '2025-03-06', '2025-03-13'),
('PIN005', 'ANG007', 'PTG003', '2025-03-07', '2025-03-14'),
('PIN006', 'ANG008', 'PTG003', '2025-03-10', '2025-03-17'),
('PIN007', 'ANG009', 'PTG005', '2025-03-11', '2025-03-18');

-- --------------------------------------------------------

--
-- Table structure for table `petugas`
--

CREATE TABLE `petugas` (
  `ID_Petugas` varchar(10) NOT NULL,
  `Nama_Petugas` varchar(100) NOT NULL,
  `Username` varchar(50) NOT NULL,
  `Password_Hash` varchar(255) NOT NULL,
  `No_Telepon` varchar(15) DEFAULT NULL,
  `Jabatan` varchar(50) DEFAULT NULL,
  `Status_Aktif` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `petugas`
--

INSERT INTO `petugas` (`ID_Petugas`, `Nama_Petugas`, `Username`, `Password_Hash`, `No_Telepon`, `Jabatan`, `Status_Aktif`) VALUES
('PTG001', 'Dewi Lestari', 'dewi_l', 'hash123', '0822222221', 'Kepala Perpustakaan', 1),
('PTG002', 'Siska Simanurung', 'siska_s', 'hash124', '0822222222', 'Pustakawan Madya', 0),
('PTG003', 'Andi Pratama', 'andi_p', 'hashbaru999', '0822222223', 'Admin Sistem', 1),
('PTG005', 'Caca Marica', 'caca_m', 'hash127', '0833333333', 'Pustakawan', 1),
('PTG006', 'Dani Setiawan', 'dani_s', 'hash128', '0822222226', 'Pustakawan', 1),
('PTG007', 'Eka Putri', 'eka_p', 'hash129', '0822222227', 'Pustakawan', 1),
('PTG008', 'Fahri Hamzah', 'fahri_h', 'hash130', '0822222228', 'Staf Sirkulasi', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `anggota`
--
ALTER TABLE `anggota`
  ADD PRIMARY KEY (`ID_Anggota`),
  ADD UNIQUE KEY `No_Identitas` (`No_Identitas`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- Indexes for table `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`ID_Buku`),
  ADD UNIQUE KEY `ISBN` (`ISBN`),
  ADD KEY `ID_Kategori` (`ID_Kategori`);

--
-- Indexes for table `denda`
--
ALTER TABLE `denda`
  ADD PRIMARY KEY (`ID_Denda`),
  ADD KEY `ID_Detail` (`ID_Detail`);

--
-- Indexes for table `detail_peminjaman`
--
ALTER TABLE `detail_peminjaman`
  ADD PRIMARY KEY (`ID_Detail`),
  ADD KEY `ID_Peminjaman` (`ID_Peminjaman`),
  ADD KEY `ID_Buku` (`ID_Buku`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`ID_Kategori`);

--
-- Indexes for table `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD PRIMARY KEY (`ID_Peminjaman`),
  ADD KEY `ID_Anggota` (`ID_Anggota`),
  ADD KEY `ID_Petugas` (`ID_Petugas`);

--
-- Indexes for table `petugas`
--
ALTER TABLE `petugas`
  ADD PRIMARY KEY (`ID_Petugas`),
  ADD UNIQUE KEY `Username` (`Username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `detail_peminjaman`
--
ALTER TABLE `detail_peminjaman`
  MODIFY `ID_Detail` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `buku`
--
ALTER TABLE `buku`
  ADD CONSTRAINT `buku_ibfk_1` FOREIGN KEY (`ID_Kategori`) REFERENCES `kategori` (`ID_Kategori`);

--
-- Constraints for table `denda`
--
ALTER TABLE `denda`
  ADD CONSTRAINT `denda_ibfk_1` FOREIGN KEY (`ID_Detail`) REFERENCES `detail_peminjaman` (`ID_Detail`);

--
-- Constraints for table `detail_peminjaman`
--
ALTER TABLE `detail_peminjaman`
  ADD CONSTRAINT `detail_peminjaman_ibfk_1` FOREIGN KEY (`ID_Peminjaman`) REFERENCES `peminjaman` (`ID_Peminjaman`),
  ADD CONSTRAINT `detail_peminjaman_ibfk_2` FOREIGN KEY (`ID_Buku`) REFERENCES `buku` (`ID_Buku`);

--
-- Constraints for table `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD CONSTRAINT `peminjaman_ibfk_1` FOREIGN KEY (`ID_Anggota`) REFERENCES `anggota` (`ID_Anggota`),
  ADD CONSTRAINT `peminjaman_ibfk_2` FOREIGN KEY (`ID_Petugas`) REFERENCES `petugas` (`ID_Petugas`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
