-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 19, 2026 at 05:39 AM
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
-- Database: `sound`
--

-- --------------------------------------------------------

--
-- Table structure for table `add_albums`
--

CREATE TABLE `add_albums` (
  `album_id` int(11) NOT NULL,
  `album_name` text DEFAULT NULL,
  `artist_id` int(11) DEFAULT NULL,
  `album_year` int(11) DEFAULT NULL,
  `album_image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `add_albums`
--

INSERT INTO `add_albums` (`album_id`, `album_name`, `artist_id`, `album_year`, `album_image`) VALUES
(6, 'Bollywood', NULL, NULL, '2.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `add_songs`
--

CREATE TABLE `add_songs` (
  `s_id` int(11) NOT NULL,
  `song_name` varchar(255) NOT NULL,
  `song_image` varchar(255) NOT NULL,
  `song_audio` text NOT NULL,
  `album_id` int(11) NOT NULL,
  `artist_id` int(11) DEFAULT NULL,
  `year_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `add_songs`
--

INSERT INTO `add_songs` (`s_id`, `song_name`, `song_image`, `song_audio`, `album_id`, `artist_id`, `year_id`) VALUES
(52, 'Agency', '1773835190talha.jpg', 'Agency - Talha Anjum  Rap Demon  Prod. by UMAIR (Official Lyric Video).mp3', 6, 28, 4),
(53, 'Balli Aur Mein', '1773835190talha.jpg', '06. Balli Aur Mein - Talha Anjum ( Prod by Jokhay).mp3', 6, 28, 7),
(54, 'Karachi Mera', '1773835190talha.jpg', '05. Karachi Mera - Talha Anjum ( Prod by Kishore & Jokhay ).mp3', 6, 28, 7),
(56, 'Thaam Lo', 'atif.jpg', 'Thaam Lo - Lyrics _ Atif Aslam _ Lyrical Box.mp4', 6, 33, 11),
(57, 'Khamoshiyan ', 'arjeet3.jpg', 'Arijit Singh _ Jeet Gannguli - Khamoshiyan (Lyrics) (1).mp4', 6, 32, 11),
(58, 'Kana Yari', 'kaifi.jpg', '__ Kana Yaari __ Eva B, Kaifi Khalil, Abdul Wahab __ lyrics __.mp4', 6, 34, 3),
(59, 'Zaroori Tha', '1773392286ustad-rahat-fateh-ali-khan.jpg', 'Zaroori Tha Full Song With Lyrics _ Rahat Fateh Ali Khan _ BACK 2 LOVE _ Suron ki Kavyanjali [SKK] 🎼.mp4', 6, 35, 6);

-- --------------------------------------------------------

--
-- Table structure for table `add_video`
--

CREATE TABLE `add_video` (
  `video_id` int(11) NOT NULL,
  `video_name` text DEFAULT NULL,
  `video_image` varchar(255) NOT NULL,
  `add_video` text DEFAULT NULL,
  `album_id` int(11) DEFAULT NULL,
  `artist_id` int(11) DEFAULT NULL,
  `year_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `add_video`
--

INSERT INTO `add_video` (`video_id`, `video_name`, `video_image`, `add_video`, `album_id`, `artist_id`, `year_id`) VALUES
(19, 'Kahani Suno ', '1773883648kahani-suno.jpg', 'Kahani Suno.mp4', 6, 34, 3),
(20, 'Rafta Rafta', '1.jpg', 'Rafta Rafta.mp4', 6, 33, 4),
(21, 'Downers At Dusk', '1773835190talha.jpg', 'Downers At Dusk - Talha Anjum _ Prod. by Umair (Official Music Video).mp4', 6, 28, 2),
(22, 'Phir Bhi Tumko Chaahunga', 'arjeet3.jpg', 'videoplayback.mp4', 6, 32, 11),
(23, 'Main Tenu Samjhawan Ki', '1773392286ustad-rahat-fateh-ali-khan.jpg', 'Main Tenu Samjhawan Ki- Rahat Fateh Ali Khan _ Virsa _ Latest Punjabi Song _ Sad Romantic Song.mp4', 6, 35, 6),
(24, 'Surili Akhiyon Wale', 'ustad-rahat-fateh-ali-khan.jpg', 'Surili Akhiyon Wale Full (Video) - Veer_Salman Khan_Zarine Khan_Rahat Fateh Ali Khan.mp4', 6, 35, 6);

-- --------------------------------------------------------

--
-- Table structure for table `artist`
--

CREATE TABLE `artist` (
  `artist_id` int(11) NOT NULL,
  `artist_name` varchar(100) NOT NULL,
  `artist_image` varchar(255) NOT NULL,
  `artist_description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `artist`
--

INSERT INTO `artist` (`artist_id`, `artist_name`, `artist_image`, `artist_description`) VALUES
(28, 'Talha Anjum', '1773835190talha.jpg', '\"A lyrical powerhouse from the streets of Karachi, blending raw emotions with poetic depth to redefine Urdu Hip-Hop.\"'),
(32, 'Arijit Singh', 'arjeet3.jpg', 'The undisputed king of modern playback singing, known for his hauntingly soulful voice that defines the language of love and heartbreak for millions'),
(33, 'Atif Aslam', 'atif.jpg', '\"A global musical powerhouse and the \'King of Romance,\' world-renowned for his unique vocal texture and soul-stirring ballads that have defined modern South Asian pop.\"'),
(34, 'Kaifi Khalil', 'kaifi.jpg', '\"The soulful voice of Lyari, who became a global sensation by blending traditional Balochi folk with modern indie-pop emotions.\"'),
(35, 'Rahat Fate Ali Khan', '1773392286ustad-rahat-fateh-ali-khan.jpg', '\"The legendary torchbearer of the Qawwali tradition, globally revered for his ethereal Sufi vocals and his mastery in blending classical roots with contemporary melodies.\"');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `name` varchar(20) DEFAULT NULL,
  `email` varchar(20) DEFAULT NULL,
  `contact` varchar(20) DEFAULT NULL,
  `message` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id`, `name`, `email`, `contact`, `message`) VALUES
(1, 'laiba', 'laibaRao123@gmail.co', '00987654532', 'keep it up'),
(3, 'Anzal iqbal', 'anzaliqbal3@gmail.co', '03130365502', 'done'),
(4, 'Anzal iqbal', 'anzaliqbal3@gmail.co', '03130365502', 'done'),
(5, 'Anzal iqbal', 'anzaliqbal3@gmail.co', '03130365502', 'Code correct');

-- --------------------------------------------------------

--
-- Table structure for table `register`
--

CREATE TABLE `register` (
  `id` int(11) NOT NULL,
  `Name` varchar(20) DEFAULT NULL,
  `Email` varchar(50) DEFAULT NULL,
  `Password` varchar(8) DEFAULT NULL,
  `Address` varchar(100) DEFAULT NULL,
  `phone_no` varchar(11) DEFAULT NULL,
  `Role` varchar(30) DEFAULT 'user',
  `Status` varchar(20) DEFAULT 'unverfied'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `register`
--

INSERT INTO `register` (`id`, `Name`, `Email`, `Password`, `Address`, `phone_no`, `Role`, `Status`) VALUES
(1, 'ali', 'ali@gmail.com', '1234', 'karachi', '00344789', 'user', 'verified'),
(3, 'anzal', 'admin@gmail.com', '2345', 'karachi', '04322223233', 'admin', 'verified'),
(10, 'Anzal', 'anzaliqbal3@gmail.com', '1234', '2/554 Karachi', '03130365502', 'user', 'verified');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `r_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `item_type` enum('audio','video') NOT NULL,
  `user_name` varchar(100) DEFAULT NULL,
  `rating` int(11) DEFAULT NULL CHECK (`rating` >= 1 and `rating` <= 5),
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`r_id`, `item_id`, `item_type`, `user_name`, `rating`, `comment`, `created_at`) VALUES
(1, 17, 'video', 'Anzal', 5, 'Good song', '2026-03-16 16:58:48'),
(2, 17, 'video', 'Anzal', 5, 'Nice song\r\n', '2026-03-17 14:38:41'),
(3, 51, 'audio', 'Anzal', 5, 'Good song', '2026-03-17 14:47:52'),
(4, 14, 'audio', 'Anzal', 5, 'Good', '2026-03-17 15:40:31'),
(5, 22, 'audio', '', 5, '', '2026-03-19 00:38:06');

-- --------------------------------------------------------

--
-- Table structure for table `song_year`
--

CREATE TABLE `song_year` (
  `year_id` int(11) NOT NULL,
  `release_year` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `song_year`
--

INSERT INTO `song_year` (`year_id`, `release_year`) VALUES
(1, 2024),
(2, 2023),
(3, 2022),
(4, 2021),
(5, 2020),
(6, 2013),
(7, 2019),
(11, 2018);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `add_albums`
--
ALTER TABLE `add_albums`
  ADD PRIMARY KEY (`album_id`);

--
-- Indexes for table `add_songs`
--
ALTER TABLE `add_songs`
  ADD PRIMARY KEY (`s_id`),
  ADD KEY `cat_id` (`album_id`),
  ADD KEY `artist_id` (`artist_id`),
  ADD KEY `year_id` (`year_id`);

--
-- Indexes for table `add_video`
--
ALTER TABLE `add_video`
  ADD PRIMARY KEY (`video_id`),
  ADD KEY `album_id` (`album_id`),
  ADD KEY `artist_id` (`artist_id`),
  ADD KEY `year_id` (`year_id`);

--
-- Indexes for table `artist`
--
ALTER TABLE `artist`
  ADD PRIMARY KEY (`artist_id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `register`
--
ALTER TABLE `register`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`r_id`);

--
-- Indexes for table `song_year`
--
ALTER TABLE `song_year`
  ADD PRIMARY KEY (`year_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `add_albums`
--
ALTER TABLE `add_albums`
  MODIFY `album_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `add_songs`
--
ALTER TABLE `add_songs`
  MODIFY `s_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `add_video`
--
ALTER TABLE `add_video`
  MODIFY `video_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `artist`
--
ALTER TABLE `artist`
  MODIFY `artist_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `register`
--
ALTER TABLE `register`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `r_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `song_year`
--
ALTER TABLE `song_year`
  MODIFY `year_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `add_songs`
--
ALTER TABLE `add_songs`
  ADD CONSTRAINT `add_songs_ibfk_1` FOREIGN KEY (`album_id`) REFERENCES `add_albums` (`album_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `add_songs_ibfk_2` FOREIGN KEY (`artist_id`) REFERENCES `artist` (`artist_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `year_id` FOREIGN KEY (`year_id`) REFERENCES `song_year` (`year_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `add_video`
--
ALTER TABLE `add_video`
  ADD CONSTRAINT `add_video_ibfk_1` FOREIGN KEY (`album_id`) REFERENCES `add_albums` (`album_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `add_video_ibfk_2` FOREIGN KEY (`artist_id`) REFERENCES `artist` (`artist_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `add_video_ibfk_3` FOREIGN KEY (`year_id`) REFERENCES `song_year` (`year_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
