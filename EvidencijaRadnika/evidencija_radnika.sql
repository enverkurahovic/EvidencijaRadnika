-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 23, 2026 at 05:40 PM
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
-- Database: `evidencija_radnika`
--

-- --------------------------------------------------------

--
-- Table structure for table `angazman`
--

CREATE TABLE `angazman` (
  `RadnikID` int(11) NOT NULL,
  `ProjekatID` int(11) NOT NULL,
  `DatumAngazovanja` date DEFAULT NULL,
  `BrojSati` int(11) DEFAULT NULL,
  `OpisPosla` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `angazman`
--

INSERT INTO `angazman` (`RadnikID`, `ProjekatID`, `DatumAngazovanja`, `BrojSati`, `OpisPosla`) VALUES
(3, 11, '2025-05-24', 120, 'Programer'),
(4, 7, '2021-01-20', 180, 'Programer'),
(5, 6, '2023-05-24', 100, 'Backend\r\n'),
(8, 5, '2023-06-15', 135, 'Marketing'),
(8, 15, '2023-05-24', 140, 'Dizajner'),
(9, 14, '2020-01-01', 90, 'Testiranje');

-- --------------------------------------------------------

--
-- Table structure for table `istorija_rm_radnika`
--

CREATE TABLE `istorija_rm_radnika` (
  `RadnikID` int(11) NOT NULL,
  `RadnoMestoID` int(11) NOT NULL,
  `DatumPocetka` date DEFAULT NULL,
  `DatumZavrsetka` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kvalifikacija`
--

CREATE TABLE `kvalifikacija` (
  `KvalifikacijaID` int(11) NOT NULL,
  `Naziv` varchar(100) DEFAULT NULL,
  `Koeficijent` decimal(5,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kvalifikacija`
--

INSERT INTO `kvalifikacija` (`KvalifikacijaID`, `Naziv`, `Koeficijent`) VALUES
(1, 'Programer', 2.50),
(2, NULL, NULL),
(3, 'Dizajner', 3.00),
(4, 'Marketing', 1.50);

-- --------------------------------------------------------

--
-- Table structure for table `projekat`
--

CREATE TABLE `projekat` (
  `ProjekatID` int(11) NOT NULL,
  `Naziv` varchar(100) DEFAULT NULL,
  `DatumPocetka` date DEFAULT NULL,
  `Budzet` decimal(10,2) DEFAULT NULL,
  `ProjekatZavrsen` tinyint(1) DEFAULT NULL,
  `Opis` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `projekat`
--

INSERT INTO `projekat` (`ProjekatID`, `Naziv`, `DatumPocetka`, `Budzet`, `ProjekatZavrsen`, `Opis`) VALUES
(2, 'Mobilna aplikacija', '2023-10-01', 8000.00, 1, 'Android aplikacija'),
(3, 'ERP Sistem', '2022-05-20', 15000.00, 0, 'Poslovni softver'),
(4, 'Evidencija Radnika', '2024-01-15', 50000.00, 0, 'Desktop aplikacija za radnike'),
(5, 'Web Shop', '2023-09-10', 120000.00, 1, 'Online prodavnica'),
(6, 'Mobilna Aplikacija', '2024-03-01', 80000.00, 0, 'Android aplikacija'),
(7, 'ERP Sistem', '2022-06-20', 250000.00, 1, 'Poslovni informacioni sistem'),
(8, 'Hotel Management', '2021-11-12', 95000.00, 1, 'Sistem za upravljanje hotelom'),
(9, 'Student Service', '2024-02-05', 67000.00, 0, 'Fakultetski informacioni sistem'),
(10, 'Inventory System', '2023-07-18', 110000.00, 1, 'Magacinsko poslovanje'),
(11, 'Fitness App', '2024-04-10', 72000.00, 0, 'Mobilna fitness aplikacija'),
(14, 'Alpha', '2021-03-12', 12000.00, 1, 'Web Aplikacija'),
(15, 'Beta', '2017-05-27', 13500.00, 1, 'Desktop aplikacija');

-- --------------------------------------------------------

--
-- Table structure for table `radnik`
--

CREATE TABLE `radnik` (
  `RadnikID` int(11) NOT NULL,
  `Ime` varchar(100) DEFAULT NULL,
  `Prezime` varchar(100) DEFAULT NULL,
  `DatumRodjenja` date DEFAULT NULL,
  `DatumZaposlenja` date DEFAULT NULL,
  `KvalifikacijaID` int(11) DEFAULT NULL,
  `Telefon` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `radnik`
--

INSERT INTO `radnik` (`RadnikID`, `Ime`, `Prezime`, `DatumRodjenja`, `DatumZaposlenja`, `KvalifikacijaID`, `Telefon`) VALUES
(3, 'Ana', 'Ilic', '1999-05-12', '2023-04-04', 1, '0642533201'),
(4, 'Dragan', 'Jovanovic', '1985-06-11', '2002-11-09', 1, '0649725326'),
(5, 'Jovana', 'Nikolic', '1996-07-03', '2024-04-15', 1, '0642543122'),
(7, 'Marija', 'Stamenkovic', '2002-03-14', '2025-03-11', 1, '0659228321'),
(8, 'Nikola', 'Nokic', '1987-05-11', '2010-02-01', 3, '0669212455'),
(9, 'Andrija', 'Antonic', '1998-02-12', '2024-04-11', 4, '0642537622');

-- --------------------------------------------------------

--
-- Table structure for table `radno_mesto`
--

CREATE TABLE `radno_mesto` (
  `RadnoMestoID` int(11) NOT NULL,
  `Naziv` varchar(100) DEFAULT NULL,
  `Opis` text DEFAULT NULL,
  `PocetnaPlata` decimal(10,2) DEFAULT NULL,
  `NajvisaPlata` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `angazman`
--
ALTER TABLE `angazman`
  ADD PRIMARY KEY (`RadnikID`,`ProjekatID`),
  ADD KEY `ProjekatID` (`ProjekatID`);

--
-- Indexes for table `istorija_rm_radnika`
--
ALTER TABLE `istorija_rm_radnika`
  ADD PRIMARY KEY (`RadnikID`,`RadnoMestoID`),
  ADD KEY `RadnoMestoID` (`RadnoMestoID`);

--
-- Indexes for table `kvalifikacija`
--
ALTER TABLE `kvalifikacija`
  ADD PRIMARY KEY (`KvalifikacijaID`);

--
-- Indexes for table `projekat`
--
ALTER TABLE `projekat`
  ADD PRIMARY KEY (`ProjekatID`);

--
-- Indexes for table `radnik`
--
ALTER TABLE `radnik`
  ADD PRIMARY KEY (`RadnikID`),
  ADD KEY `KvalifikacijaID` (`KvalifikacijaID`);

--
-- Indexes for table `radno_mesto`
--
ALTER TABLE `radno_mesto`
  ADD PRIMARY KEY (`RadnoMestoID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `kvalifikacija`
--
ALTER TABLE `kvalifikacija`
  MODIFY `KvalifikacijaID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `projekat`
--
ALTER TABLE `projekat`
  MODIFY `ProjekatID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `radnik`
--
ALTER TABLE `radnik`
  MODIFY `RadnikID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `radno_mesto`
--
ALTER TABLE `radno_mesto`
  MODIFY `RadnoMestoID` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `angazman`
--
ALTER TABLE `angazman`
  ADD CONSTRAINT `angazman_ibfk_1` FOREIGN KEY (`RadnikID`) REFERENCES `radnik` (`RadnikID`),
  ADD CONSTRAINT `angazman_ibfk_2` FOREIGN KEY (`ProjekatID`) REFERENCES `projekat` (`ProjekatID`);

--
-- Constraints for table `istorija_rm_radnika`
--
ALTER TABLE `istorija_rm_radnika`
  ADD CONSTRAINT `istorija_rm_radnika_ibfk_1` FOREIGN KEY (`RadnikID`) REFERENCES `radnik` (`RadnikID`),
  ADD CONSTRAINT `istorija_rm_radnika_ibfk_2` FOREIGN KEY (`RadnoMestoID`) REFERENCES `radno_mesto` (`RadnoMestoID`);

--
-- Constraints for table `radnik`
--
ALTER TABLE `radnik`
  ADD CONSTRAINT `radnik_ibfk_1` FOREIGN KEY (`KvalifikacijaID`) REFERENCES `kvalifikacija` (`KvalifikacijaID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
