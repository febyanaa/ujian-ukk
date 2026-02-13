-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Feb 13, 2026 at 10:03 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ujikom_12rpl2_feby`
--

-- --------------------------------------------------------

--
-- Table structure for table `input-asprirasi`
--

CREATE TABLE `input-asprirasi` (
  `id_pelaporan` int NOT NULL,
  `nis` varchar(10) NOT NULL,
  `id_kategori` int NOT NULL,
  `lokasi` varchar(50) NOT NULL,
  `ket` varchar(50) NOT NULL,
  `status` enum('Menunggu','Proses','Selesai','') NOT NULL,
  `feedback` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `tanggal` timestamp NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `input-asprirasi`
--

INSERT INTO `input-asprirasi` (`id_pelaporan`, `nis`, `id_kategori`, `lokasi`, `ket`, `status`, `feedback`, `tanggal`) VALUES
(1, '001', 2, 'kelas', 'banjir', 'Proses', NULL, '0000-00-00 00:00:00'),
(6, '001', 2, 'sdfszd', 'gelap', 'Proses', NULL, '0000-00-00 00:00:00'),
(7, '001', 2, 'sdfszd', 'gelap', 'Proses', NULL, '0000-00-00 00:00:00'),
(21, '001', 2, 'kantor', '', 'Proses', NULL, '0000-00-00 00:00:00'),
(22, '001', 2, 'kantor', 'bocor', 'Proses', NULL, '0000-00-00 00:00:00'),
(23, '123', 2, 'kantor', 'tanaman rusak', 'Proses', NULL, '0000-00-00 00:00:00'),
(24, '123', 2, 'kantor', 'tanaman rusak parahh', 'Proses', NULL, '2026-02-12 17:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id_kategori` int NOT NULL,
  `ket_kategori` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id_kategori`, `ket_kategori`) VALUES
(1, 'sarana kelas'),
(2, 'lingkungan'),
(5, 'kantin');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `nis` varchar(10) DEFAULT NULL,
  `kelas` varchar(35) DEFAULT NULL,
  `role` enum('siswa','admin') NOT NULL DEFAULT 'siswa'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `username`, `password`, `nis`, `kelas`, `role`) VALUES
(1, 'pebiimut', '$2y$10$0rmyA4xTcYhk5QFPZDlhRuP/w2p4RkLHhAQYfd5pWrRafIbabKTl6', '001', 'king', 'siswa'),
(2, 'askiak', '$2y$10$e52aw6J.2CRJq2eMD9/t0uWmBsJSypkz6XZb5P.BqJdLYvO1m9dA.', '002', '12 rpl', 'siswa'),
(3, 'keonho', '123', '140212', 'rpl 2', 'admin'),
(5, 'jamas', '$2y$10$qePHDrnSFOE6SCw0Ntm0ruWH3qyCo2w17c1dfRK8..ci7D0/h5UGG', '004', '11', 'siswa'),
(6, 'rika', '$2y$10$hARxe2POAgpEhBIIPJesUO7Ej4H3.Oblx.pXxsz.ySdDI/uKUkl1u', '505', '10', 'siswa'),
(7, 'jayanti', '$2y$10$XF/6iz01BRQC3wKjFivMbuTdgp9zPUWSVk353H2c/VWnWDetywbfe', '123', '12 RPL 5', 'siswa');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `input-asprirasi`
--
ALTER TABLE `input-asprirasi`
  ADD PRIMARY KEY (`id_pelaporan`),
  ADD KEY `nis` (`nis`),
  ADD KEY `id_kategori` (`id_kategori`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nis` (`nis`),
  ADD UNIQUE KEY `kelas` (`kelas`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `input-asprirasi`
--
ALTER TABLE `input-asprirasi`
  MODIFY `id_pelaporan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id_kategori` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `input-asprirasi`
--
ALTER TABLE `input-asprirasi`
  ADD CONSTRAINT `input-asprirasi_ibfk_1` FOREIGN KEY (`nis`) REFERENCES `user` (`nis`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `input-asprirasi_ibfk_2` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
