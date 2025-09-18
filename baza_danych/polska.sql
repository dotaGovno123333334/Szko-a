-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Wrz 18, 2025 at 02:01 PM
-- Wersja serwera: 10.4.32-MariaDB
-- Wersja PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `polska`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `miasta`
--

CREATE TABLE `miasta` (
  `id` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `wojewodztwo` int(11) DEFAULT NULL,
  `powiat` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `miasta`
--

INSERT INTO `miasta` (`id`, `name`, `wojewodztwo`, `powiat`) VALUES
(1, 'Warszawa', 1, 1),
(2, 'Kraków', 2, 2),
(3, 'Poznań', 3, 3),
(4, 'Nowy Sącz', 2, 4),
(5, 'Płock', 1, 5),
(6, 'Legionowo', 1, 1),
(7, 'Wieliczka', 2, 2),
(1, 'Wrocław', 1, 1),
(2, 'Bydgoszcz', 2, 2),
(3, 'Lublin', 3, 3),
(4, 'Zielona Góra', 4, 4),
(5, 'Łódź', 5, 5),
(6, 'Kraków', 6, 6),
(7, 'Warszawa', 7, 7),
(8, 'Opole', 8, 8),
(9, 'Rzeszów', 9, 9),
(10, 'Białystok', 10, 10),
(11, 'Gdańsk', 11, 11),
(12, 'Katowice', 12, 12),
(13, 'Kielce', 13, 13),
(14, 'Olsztyn', 14, 14),
(15, 'Poznań', 15, 15),
(16, 'Szczecin', 16, 16);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `osoby`
--

CREATE TABLE `osoby` (
  `id` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `miasto` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `osoby`
--

INSERT INTO `osoby` (`id`, `name`, `miasto`) VALUES
(1, 'Jan Kowalski', 1),
(2, 'Anna Nowak', 2),
(3, 'Piotr Zieliński', 3),
(4, 'Maria Wiśniewska', 4),
(5, 'Tomasz Wójcik', 5),
(6, 'Agnieszka Lewandowska', 6),
(7, 'Marek Kamiński', 7),
(1, 'Jan Kowalski', 1),
(2, 'Anna Nowak', 2),
(3, 'Piotr Wiśniewski', 3),
(4, 'Maria Zielińska', 4),
(5, 'Tomasz Kamiński', 5),
(6, 'Katarzyna Lewandowska', 6),
(7, 'Michał Wójcik', 7),
(8, 'Agnieszka Kaczmarek', 8),
(9, 'Rafał Mazur', 9),
(10, 'Ewa Król', 10),
(11, 'Paweł Jabłoński', 11),
(12, 'Barbara Dudek', 12),
(13, 'Grzegorz Adamczyk', 13),
(14, 'Monika Pawlak', 14),
(15, 'Wojciech Walczak', 15),
(16, 'Natalia Piątek', 16);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `powiaty`
--

CREATE TABLE `powiaty` (
  `id` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `wojewodztwo` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `powiaty`
--

INSERT INTO `powiaty` (`id`, `name`, `wojewodztwo`) VALUES
(1, 'Warszawa', 1),
(2, 'Kraków', 2),
(3, 'Poznań', 3),
(4, 'Nowy Sącz', 2),
(5, 'Płock', 1),
(1, 'Wrocław', 1),
(2, 'Bydgoszcz', 2),
(3, 'Lublin', 3),
(4, 'Zielona Góra', 4),
(5, 'Łódź', 5),
(6, 'Kraków', 6),
(7, 'Warszawa', 7),
(8, 'Opole', 8),
(9, 'Rzeszów', 9),
(10, 'Białystok', 10),
(11, 'Gdańsk', 11),
(12, 'Katowice', 12),
(13, 'Kielce', 13),
(14, 'Olsztyn', 14),
(15, 'Poznań', 15),
(16, 'Szczecin', 16);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `wojewodztwa`
--

CREATE TABLE `wojewodztwa` (
  `id` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wojewodztwa`
--

INSERT INTO `wojewodztwa` (`id`, `name`) VALUES
(0, 'Slaskie'),
(0, 'Lodzkie'),
(0, 'Malopolskie'),
(1, 'Mazowieckie'),
(2, 'Małopolskie'),
(3, 'Wielkopolskie'),
(1, 'Dolnośląskie'),
(2, 'Kujawsko-Pomorskie'),
(3, 'Lubelskie'),
(4, 'Lubuskie'),
(5, 'Łódzkie'),
(6, 'Małopolskie'),
(7, 'Mazowieckie'),
(8, 'Opolskie'),
(9, 'Podkarpackie'),
(10, 'Podlaskie'),
(11, 'Pomorskie'),
(12, 'Śląskie'),
(13, 'Świętokrzyskie'),
(14, 'Warmińsko-Mazurskie'),
(15, 'Wielkopolskie'),
(16, 'Zachodniopomorskie');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
