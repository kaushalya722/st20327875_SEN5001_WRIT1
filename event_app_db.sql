-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Mar 03, 2026 at 08:35 PM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `event_app_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

DROP TABLE IF EXISTS `events`;
CREATE TABLE IF NOT EXISTS `events` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) DEFAULT NULL,
  `description` text,
  `event_date` date DEFAULT NULL,
  `location` varchar(100) DEFAULT NULL,
  `time` varchar(100) NOT NULL,
  `price` varchar(100) NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `title`, `description`, `event_date`, `location`, `time`, `price`, `image_url`) VALUES
(16, 'Food Truck Festivals', ': Food truck festival descriptions should emphasize the variety of cuisines, the lively outdoor atmosphere, and the unique, gourmet nature of the street food. ', '2026-04-05', 'ICBT Campus', '10:00 AM', 'Free Entrance', 'https://img.freepik.com/free-psd/flat-design-food-truck-festival-square-flyer_23-2149811075.jpg?semt=ais_rp_progressive&w=740&q=80'),
(15, 'Art Workshop', 'An effective art workshop description is an engaging, structured guide outlining the, session\'s creative goals, techniques covered, materials, and instructor expertise.', '2026-09-11', 'ICBT Campus ', '10:00 AM - 01:00 PM', 'LKR 500 per participant', 'https://www.shutterstock.com/image-vector/art-studio-school-subject-banner-600nw-1787357537.jpg'),
(10, 'Career & Job Fairs', 'Career and job fairs are organized, in-person or virtual networking events where employers, recruiters, and hiring managers meet job seekers to discuss job opportunities, company culture, and internships.', '2026-04-02', 'ICBT Campus Study Area', '10:00 AM - 4:00 PM', 'Free entrance', 'https://resources.workable.com/wp-content/uploads/2017/12/job-fair-feaured.png'),
(11, 'Food Stall 2026', 'A food stall (or food booth/kiosk) is a temporary, often outdoor, setup for preparing and selling food, typically found at markets, festivals, and high-foot-traffic areas.', '2026-03-22', 'ICBT Entrance', '10:00 AM', 'Free entrance', 'https://static.vecteezy.com/system/resources/previews/050/839/926/non_2x/yatai-japanese-food-stall-cartoon-illustration-vector.jpg'),
(5, 'Party Night', 'A night party is an energetic, sensory-rich evening event characterized by low, dramatic lighting (fairy lights, lanterns), high-energy music, and a vibrant, celebratory atmosphere. Common elements include themed decor, crafted cocktails, dancing, and close-knit socializing to foster connection, often lasting until late in the night. ', '2026-04-04', 'ICBT Campus', '6:00 PM - 9:00 PM', 'LKR 800 per participant', 'https://thumbs.dreamstime.com/b/night-dance-party-music-night-poster-template-electro-style-concert-disco-club-party-event-flyer-invitation-night-dance-party-118147281.jpg'),
(9, 'Flutter Workshop', 'This hands-on Flutter workshop empowers developers to build, test, and deploy cross-platform applications for iOS, Android, and web from a single codebase using the Dart language.', '2026-01-19', 'ICBT Campus', '10:00 AM - 12:00 PM', 'LKR 500 per participant', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSe5SstzY24WeO7chIrSQz7lBP1p63gE4OKiw&s');

-- --------------------------------------------------------

--
-- Table structure for table `event_feedback`
--

DROP TABLE IF EXISTS `event_feedback`;
CREATE TABLE IF NOT EXISTS `event_feedback` (
  `id` int NOT NULL AUTO_INCREMENT,
  `event_id` int DEFAULT NULL,
  `username` varchar(100) NOT NULL,
  `comment` text,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `event_feedback`
--

INSERT INTO `event_feedback` (`id`, `event_id`, `username`, `comment`) VALUES
(2, 2, 'Kaushalya Kumari', 'nice work'),
(3, 4, 'Jhon Perera', 'Great Workshop'),
(5, 10, 'Kamal', 'Great Work!'),
(8, 10, 'Kaushalya Kumai', 'Excellent'),
(7, 5, 'jjj', 'kkk');

-- --------------------------------------------------------

--
-- Table structure for table `event_registrations`
--

DROP TABLE IF EXISTS `event_registrations`;
CREATE TABLE IF NOT EXISTS `event_registrations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `event_id` int DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `event_registrations`
--

INSERT INTO `event_registrations` (`id`, `event_id`, `name`, `email`) VALUES
(1, 2, 'kaushalya kumari', 'kaushalya@ggmail.com'),
(2, 4, 'Jhoe Perera', 'Jhone@gmail.com'),
(3, 3, 'Kaushalya Kumari', 'kaushalya@gmail.com'),
(4, 3, 'Brown Smith', 'smith@gmail.com'),
(5, 5, 'Kaushalya Kumari', 'kaushalya@gmail.com'),
(6, 15, 'Kaushalya Kumari', 'kaushalya@gmail.com'),
(7, 10, 'Kaushalya Kumari', 'kaushalya@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=MyISAM AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`) VALUES
(14, 'Kaushalya Kumari', 'kaushalya@gmail.com', '123', 'User'),
(8, 'mark', 'mark@gmail.com', '123', 'admin'),
(9, 'Kaushalya K', 'kau@gmail.com', '123', 'User'),
(11, '', '', '', 'User'),
(12, 'kaushalya', 'kaushalya@.com', '123', 'User'),
(13, 'Kaushalya K', 'kumari@gmail.comc', '123', 'User');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
