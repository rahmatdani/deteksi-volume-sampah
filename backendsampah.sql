-- phpMyAdmin SQL Dump
-- version 6.0.0-dev+20250718.d42db65a1e
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Sep 26, 2025 at 02:04 AM
-- Server version: 8.0.30
-- PHP Version: 8.4.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `backendsampah`
--

-- --------------------------------------------------------

--
-- Table structure for table `avatar_profil`
--

CREATE TABLE `avatar_profil` (
  `id` bigint UNSIGNED NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `avatar_profil`
--

INSERT INTO `avatar_profil` (`id`, `path`, `created_at`, `updated_at`) VALUES
(1, 'avatars/default_1.png', '2025-09-23 09:31:12', '2025-09-23 09:31:12'),
(2, 'avatars/default_2.png', '2025-09-23 09:31:12', '2025-09-23 09:31:12'),
(3, 'avatars/default_3.png', '2025-09-23 09:31:12', '2025-09-23 09:31:12'),
(4, 'avatars/default_4.png', '2025-09-23 09:31:12', '2025-09-23 09:31:12'),
(5, 'avatars/default_5.png', '2025-09-23 09:31:12', '2025-09-23 09:31:12'),
(6, 'avatars/default_6.png', '2025-09-23 09:31:12', '2025-09-23 09:31:12'),
(7, 'avatars/default_7.png', '2025-09-23 09:31:12', '2025-09-23 09:31:12'),
(8, 'avatars/default_8.png', '2025-09-23 09:31:12', '2025-09-23 09:31:12'),
(9, 'avatars/1758673301_26.png', '2025-09-23 16:21:41', '2025-09-23 16:21:41'),
(10, 'avatars/1758674072_26.png', '2025-09-23 16:34:32', '2025-09-23 16:34:32'),
(11, 'avatars/1758674482_26.jpg', '2025-09-23 16:41:22', '2025-09-23 16:41:22'),
(12, 'avatars/1758675267_26.jpg', '2025-09-23 16:54:27', '2025-09-23 16:54:27'),
(13, 'avatars/1758675285_26.jpg', '2025-09-23 16:54:45', '2025-09-23 16:54:45'),
(14, 'avatars/1758675325_21.jpg', '2025-09-23 16:55:25', '2025-09-23 16:55:25'),
(15, 'avatars/1758675452_27.jpg', '2025-09-23 16:57:32', '2025-09-23 16:57:32'),
(16, 'avatars/1758732325_30.jpg', '2025-09-24 08:45:25', '2025-09-24 08:45:25'),
(17, 'avatars/1758816327_32.png', '2025-09-25 08:05:27', '2025-09-25 08:05:27'),
(18, 'avatars/1758818022_33.jpg', '2025-09-25 08:33:42', '2025-09-25 08:33:42');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-livewire-rate-limiter:16d36dff9abd246c67dfac3e63b993a169af77e6', 'i:1;', 1758822364),
('laravel-cache-livewire-rate-limiter:16d36dff9abd246c67dfac3e63b993a169af77e6:timer', 'i:1758822364;', 1758822364),
('laravel-cache-livewire-rate-limiter:fe9b86df71eb0274b8b8ea7b896f0f37d7722a9f', 'i:1;', 1758797251),
('laravel-cache-livewire-rate-limiter:fe9b86df71eb0274b8b8ea7b896f0f37d7722a9f:timer', 'i:1758797251;', 1758797251);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `catatan_sampahs`
--

CREATE TABLE `catatan_sampahs` (
  `id` bigint UNSIGNED NOT NULL,
  `pengguna_id` bigint UNSIGNED NOT NULL,
  `kecamatan_id` bigint UNSIGNED NOT NULL,
  `jenis_terdeteksi` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `volume_terdeteksi_liter` decimal(8,2) DEFAULT NULL,
  `berat_kg` decimal(8,2) DEFAULT NULL,
  `foto_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_divalidasi` tinyint(1) NOT NULL DEFAULT '0',
  `waktu_setoran` timestamp NULL DEFAULT NULL,
  `points_diberikan` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `catatan_sampahs`
--

INSERT INTO `catatan_sampahs` (`id`, `pengguna_id`, `kecamatan_id`, `jenis_terdeteksi`, `volume_terdeteksi_liter`, `berat_kg`, `foto_path`, `is_divalidasi`, `waktu_setoran`, `points_diberikan`, `created_at`, `updated_at`) VALUES
(82, 32, 2, 'Organik', 5.50, 2.30, 'storage/sampah-foto/68d57f3572acd_1758822197.jpg', 1, '2025-09-25 09:43:17', 0, '2025-09-25 09:43:17', '2025-09-25 10:06:59'),
(83, 33, 3, 'Organik', 13.50, 6.75, 'storage/sampah-foto/68d57f5368d2c_1758822227.jpg', 0, '2025-09-25 09:43:47', 0, '2025-09-25 09:43:47', '2025-09-25 09:56:23'),
(84, 33, 3, 'Residu', 13.50, 4.05, 'storage/sampah-foto/68d57f85d615e_1758822277.jpg', 0, '2025-09-25 09:44:37', 0, '2025-09-25 09:44:37', '2025-09-25 09:58:51');

-- --------------------------------------------------------

--
-- Table structure for table `dataset_sampahs`
--

CREATE TABLE `dataset_sampahs` (
  `id` bigint UNSIGNED NOT NULL,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `path_file` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uploaded_by` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jenis_sampahs`
--

CREATE TABLE `jenis_sampahs` (
  `id` bigint UNSIGNED NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `faktor_konversi` decimal(8,4) NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jenis_sampahs`
--

INSERT INTO `jenis_sampahs` (`id`, `nama`, `kode`, `faktor_konversi`, `deskripsi`, `created_at`, `updated_at`) VALUES
(1, 'Organik', 'ORG', 0.5000, 'Sampah yang berasal dari bahan alami yang mudah terurai', '2025-09-22 04:27:34', '2025-09-22 04:27:34'),
(2, 'Plastik', 'PLS', 0.0400, 'Sampah yang terbuat dari bahan plastik', '2025-09-22 04:27:34', '2025-09-22 04:27:34'),
(3, 'Kertas', 'KTS', 0.2500, 'Sampah yang terbuat dari bahan kertas', '2025-09-22 04:27:34', '2025-09-22 04:27:34'),
(4, 'Logam', 'LOG', 0.8000, 'Sampah yang terbuat dari bahan logam', '2025-09-22 04:27:34', '2025-09-22 04:27:34'),
(5, 'Residu', 'RSR', 0.3000, 'Sampah sisa yang tidak termasuk kategori lain', '2025-09-22 04:27:34', '2025-09-22 04:27:34');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kecamatans`
--

CREATE TABLE `kecamatans` (
  `id` bigint UNSIGNED NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kecamatans`
--

INSERT INTO `kecamatans` (`id`, `nama`, `created_at`, `updated_at`) VALUES
(1, 'Minasa Upa', '2025-09-20 15:27:50', '2025-09-20 15:27:50'),
(2, 'Mamajang', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(3, 'Makassar', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(4, 'Mariso', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(5, 'Ujung Pandang', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(6, 'Wajo', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(7, 'Bontoala', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(8, 'Tallo', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(9, 'Ujung Tanah', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(10, 'Panakkukang', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(11, 'Manggala', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(12, 'Tamalate', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(13, 'Biringkanaya', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(14, 'Mandai', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(15, 'Metro', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(16, 'Sungguminasa', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(17, 'Tompobulu', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(18, 'Tinggimoncong', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(19, 'Parangloe', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(20, 'Bontonompo', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(21, 'Bajeng', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(22, 'Bontomarannu', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(23, 'Somba Opu', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(24, 'Barombong', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(25, 'Pattallassang', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(26, 'Biringbulu', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(27, 'Sinjai', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(28, 'Depok', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(29, 'Pabuaran', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(30, 'Camba', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(31, 'Lau', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(32, 'Batang', '2025-09-22 03:37:35', '2025-09-22 03:37:35'),
(33, 'Bontosunggu', '2025-09-22 03:37:35', '2025-09-22 03:37:35');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_09_18_151432_create_kecamatans_table', 1),
(5, '2025_09_18_151454_create_rumah_tanggas_table', 1),
(6, '2025_09_18_151524_create_catatan_sampahs_table', 1),
(7, '2025_09_18_151543_create_dataset_sampahs_table', 1),
(8, '2025_09_18_151651_create_personal_access_tokens_table', 1),
(9, '2025_09_19_052642_create_penggunas_table', 1),
(10, '2025_09_22_093314_make_rumah_tangga_id_nullable_in_penggunas_table', 2),
(11, '2025_09_22_111342_add_alamat_and_kecamatan_id_to_penggunas_table', 3),
(12, '2025_09_22_111530_remove_rumah_tangga_id_from_catatan_sampahs_table', 3),
(13, '2025_09_22_111557_remove_rumah_tangga_id_from_penggunas_table', 4),
(14, '2025_09_22_111618_drop_rumah_tanggas_table', 4),
(15, '2025_09_22_114205_fix_catatan_sampahs_foreign_keys', 5),
(16, '2025_09_22_122701_create_jenis_sampahs_table', 6),
(17, '2025_09_22_122748_add_jenis_sampah_id_to_catatan_sampahs_table', 7),
(18, '2025_09_23_172702_create_avatar_profil_table', 8),
(19, '2025_09_23_172742_add_avatar_profil_id_to_penggunas_table', 8),
(20, '2025_09_24_180059_remove_unnecessary_columns_from_catatan_sampahs_table', 9),
(21, 'add_mobile_columns_to_catatan_sampahs_table', 10),
(23, '2025_09_25_235503_cleanup_catatan_sampahs_table', 11),
(24, 'remove_jenis_sampah_id_from_catatan_sampahs', 11),
(25, 'remove_unnecessary_columns_from_catatan_sampahs', 11);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penggunas`
--

CREATE TABLE `penggunas` (
  `id` bigint UNSIGNED NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('user') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `points` int NOT NULL DEFAULT '0',
  `streak_days` int NOT NULL DEFAULT '0',
  `last_scan_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `alamat` text COLLATE utf8mb4_unicode_ci,
  `kecamatan_id` bigint UNSIGNED DEFAULT NULL,
  `avatar_profil_id` bigint UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `penggunas`
--

INSERT INTO `penggunas` (`id`, `nama`, `email`, `email_verified_at`, `password`, `role`, `points`, `streak_days`, `last_scan_at`, `remember_token`, `created_at`, `updated_at`, `alamat`, `kecamatan_id`, `avatar_profil_id`) VALUES
(32, 'ahwan', 'ahwan@gmail.com', NULL, '$2y$12$0bQs2VvRMDM4NkPFJnxbPewLpeo1.LvakyOH1aOZuycf4dF0jCAtG', 'user', 0, 0, NULL, NULL, '2025-09-25 07:08:15', '2025-09-25 08:05:27', 'Alamat baru pengguna', 2, 17),
(33, 'fadhlan', 'fadhlan@gmail.com', NULL, '$2y$12$cBkBKJXDmDmfcLas14p44u7aLCe7VLZqB8aPx9RnGH5wzS3JnACMa', 'user', 0, 0, NULL, NULL, '2025-09-25 08:33:19', '2025-09-25 08:33:55', 'rahasia', 3, 18);

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\Pengguna', 1, 'auth-token', 'd06f22ce441f6f805643c9284f4835c511335434aede9038a5dc6eff69abb25a', '[\"*\"]', NULL, NULL, '2025-09-22 01:34:45', '2025-09-22 01:34:45'),
(2, 'App\\Models\\Pengguna', 1, 'auth-token', '87d985077baf8b6b0dbfee6adde30c7895ce86ce94f3d8ecb029ebb9714aadfb', '[\"*\"]', NULL, NULL, '2025-09-22 01:40:52', '2025-09-22 01:40:52'),
(3, 'App\\Models\\Pengguna', 7, 'auth-token', '9dc63045d9442a9c7b5dd5022324d493682496a57ffaa55308acf4e628d15e1e', '[\"*\"]', NULL, NULL, '2025-09-22 04:03:15', '2025-09-22 04:03:15'),
(4, 'App\\Models\\Pengguna', 7, 'auth-token', '2ea0fe1a66c06eb40ed030e9f393c3d06355e1e6194c618c92b8e4a3b68d5b4d', '[\"*\"]', '2025-09-22 05:08:50', NULL, '2025-09-22 04:03:35', '2025-09-22 05:08:50'),
(5, 'App\\Models\\Pengguna', 8, 'auth-token', '8f1391cf7a6fa8eaac4e90ec265bae0de5d86ef2ecdc8dbd6e0ef31151140dd9', '[\"*\"]', NULL, NULL, '2025-09-22 18:29:26', '2025-09-22 18:29:26'),
(6, 'App\\Models\\Pengguna', 8, 'auth-token', '4fb9c55a4fbff00c555088421490b64bf1764c17a57d170837ebe531f425c57b', '[\"*\"]', '2025-09-22 18:30:25', NULL, '2025-09-22 18:29:52', '2025-09-22 18:30:25'),
(7, 'App\\Models\\Pengguna', 9, 'auth-token', '103d4cce4c0d10bd94c2ef88c019727683c7b68c75254534679fefd596eb8fdd', '[\"*\"]', NULL, NULL, '2025-09-23 01:50:43', '2025-09-23 01:50:43'),
(8, 'App\\Models\\Pengguna', 10, 'auth-token', 'e06ea6d351ea8f153ffa68fb106d4658c67f25b04a74ae349fed885e16229ed7', '[\"*\"]', NULL, NULL, '2025-09-23 01:55:33', '2025-09-23 01:55:33'),
(9, 'App\\Models\\Pengguna', 11, 'auth-token', '3a573d302fb74311a3343ce10c9f2c66ca2c94312271ba3301f7839b76c8a396', '[\"*\"]', NULL, NULL, '2025-09-23 02:07:48', '2025-09-23 02:07:48'),
(10, 'App\\Models\\Pengguna', 12, 'auth-token', '3802f7d4b9ab95759eda80cf0ff1eb0371caed2711b1e1afd6add92402ec50cf', '[\"*\"]', NULL, NULL, '2025-09-23 02:08:52', '2025-09-23 02:08:52'),
(11, 'App\\Models\\Pengguna', 13, 'auth-token', '8c90e04804063b409e8f81269912a939b42126c8287c1ada36d33a8bc63ddf24', '[\"*\"]', NULL, NULL, '2025-09-23 02:17:22', '2025-09-23 02:17:22'),
(12, 'App\\Models\\Pengguna', 14, 'auth-token', 'd2d93fe10c7101ce4faad94b9e801429a5ff775c70ea0be45f2ee0edb7ee094d', '[\"*\"]', NULL, NULL, '2025-09-23 02:26:13', '2025-09-23 02:26:13'),
(13, 'App\\Models\\Pengguna', 14, 'auth-token', '57d26002f4bd3f9ad6f99eec7d38171886c8ecade1b381408b4f37020a1ef1fe', '[\"*\"]', NULL, NULL, '2025-09-23 02:26:31', '2025-09-23 02:26:31'),
(14, 'App\\Models\\Pengguna', 13, 'auth-token', '5736dc8faaca99a86a65c290eb0e48a97314819ad7377b7988799e8277e6e764', '[\"*\"]', NULL, NULL, '2025-09-23 02:27:05', '2025-09-23 02:27:05'),
(15, 'App\\Models\\Pengguna', 13, 'auth-token', 'a6b845ac91713c2f63b33eab6ca1782bf0d1554da315377c4af9281f6f346434', '[\"*\"]', NULL, NULL, '2025-09-23 02:32:37', '2025-09-23 02:32:37'),
(16, 'App\\Models\\Pengguna', 14, 'auth-token', 'd31ec003abfa3ce70716d789bc3c29d69229793f05cdda194e69369598164d37', '[\"*\"]', NULL, NULL, '2025-09-23 02:40:27', '2025-09-23 02:40:27'),
(17, 'App\\Models\\Pengguna', 15, 'auth-token', 'a17a61dffd9158c61dd17faf48a9ce7dc0846b2d6eb023a3bfa913aa08bdc7d2', '[\"*\"]', NULL, NULL, '2025-09-23 02:46:44', '2025-09-23 02:46:44'),
(18, 'App\\Models\\Pengguna', 15, 'auth-token', 'de7e77e3017a43cf5b267fa1227b8475e3ce04b3ea9d5c7ee56d43ec694a585d', '[\"*\"]', NULL, NULL, '2025-09-23 02:46:59', '2025-09-23 02:46:59'),
(19, 'App\\Models\\Pengguna', 14, 'auth-token', '5376bb8380f80e4496f5dada8355ff9a2edcfd79e1c7c126379bbfd16714c535', '[\"*\"]', NULL, NULL, '2025-09-23 02:47:08', '2025-09-23 02:47:08'),
(20, 'App\\Models\\Pengguna', 13, 'auth-token', 'fd9e8f6423e7ee022956ff175a8fbe9e4d1bb940dbfb1010532117320403db0a', '[\"*\"]', NULL, NULL, '2025-09-23 02:47:12', '2025-09-23 02:47:12'),
(21, 'App\\Models\\Pengguna', 13, 'auth-token', '0f5501e5037b8d54bfd83793e260b652a4b9fdfe9740358bd6d4e0629a5dbff5', '[\"*\"]', NULL, NULL, '2025-09-23 02:51:28', '2025-09-23 02:51:28'),
(22, 'App\\Models\\Pengguna', 13, 'auth-token', '0287d68b1027fe4038a284a134c04640ebbaeeb41ce7582a8fc5c5d1134f392c', '[\"*\"]', NULL, NULL, '2025-09-23 02:51:31', '2025-09-23 02:51:31'),
(23, 'App\\Models\\Pengguna', 13, 'auth-token', '00a221e9daecbd4db2e2f96d1db2a02e1e63c0b0116d51b9c89328afc5cd2487', '[\"*\"]', NULL, NULL, '2025-09-23 02:51:32', '2025-09-23 02:51:32'),
(24, 'App\\Models\\Pengguna', 16, 'auth-token', '6750bdba503650900b774028bbd587c88ef7a6c7073018ad8ad3e0ff890912b0', '[\"*\"]', NULL, NULL, '2025-09-23 02:51:57', '2025-09-23 02:51:57'),
(25, 'App\\Models\\Pengguna', 16, 'auth-token', '4d2efd09e2ce10cd73ecbaad9a75cbcf322decc354d89f7798afe1e4fda37eb4', '[\"*\"]', NULL, NULL, '2025-09-23 02:52:11', '2025-09-23 02:52:11'),
(26, 'App\\Models\\Pengguna', 13, 'auth-token', '4512f981d140c5a0813559b6732e70c732e1cc5f67f3201d424672f73eab5c77', '[\"*\"]', NULL, NULL, '2025-09-23 02:55:44', '2025-09-23 02:55:44'),
(27, 'App\\Models\\Pengguna', 8, 'auth-token', '733f6f13e235bb3afe9dafd668dff0bd5137bd69f4e601703064582184a2d07d', '[\"*\"]', NULL, NULL, '2025-09-23 02:57:04', '2025-09-23 02:57:04'),
(28, 'App\\Models\\Pengguna', 13, 'auth-token', '3dacfbe5926f41b69bbbd072020a2a2df71338f2a936f74feeedc21e6be83d95', '[\"*\"]', NULL, NULL, '2025-09-23 03:00:40', '2025-09-23 03:00:40'),
(29, 'App\\Models\\Pengguna', 13, 'auth-token', '889d22ae7a8d257c5aef353200caf4d119bebfb34078e6fb9f632777565a09cd', '[\"*\"]', NULL, NULL, '2025-09-23 03:02:07', '2025-09-23 03:02:07'),
(30, 'App\\Models\\Pengguna', 17, 'auth-token', '51d0232fad2d618d2ff4f99fee785d13430c5884e4347983fa6bc5bd381b3dd4', '[\"*\"]', NULL, NULL, '2025-09-23 03:02:30', '2025-09-23 03:02:30'),
(31, 'App\\Models\\Pengguna', 13, 'auth-token', '995a7e5b2d0d7d83fd2be35a83000ba0e4795a22985a6ebb0eee5adb2a453ead', '[\"*\"]', NULL, NULL, '2025-09-23 03:10:15', '2025-09-23 03:10:15'),
(32, 'App\\Models\\Pengguna', 18, 'auth-token', 'e343ee1ffd17149d35cc533d64dcb57bb0638de935108d5e4784a985b36e4f6e', '[\"*\"]', NULL, NULL, '2025-09-23 03:19:49', '2025-09-23 03:19:49'),
(33, 'App\\Models\\Pengguna', 18, 'auth-token', '914cf24eec9cd98f24c5979bec16784fe36e9d09d4903f1295e27d039bdab0c8', '[\"*\"]', '2025-09-23 09:02:11', NULL, '2025-09-23 03:19:58', '2025-09-23 09:02:11'),
(34, 'App\\Models\\Pengguna', 19, 'auth-token', '9ecdf66ba4794a0698d2c9a541f773301bc188934409f72b7ac234525bbd0376', '[\"*\"]', NULL, NULL, '2025-09-23 04:14:24', '2025-09-23 04:14:24'),
(35, 'App\\Models\\Pengguna', 19, 'auth-token', '0b18f6d04785cec705cebc8493923f921b4084a1027ce467a03dd27a611a9215', '[\"*\"]', NULL, NULL, '2025-09-23 04:14:38', '2025-09-23 04:14:38'),
(36, 'App\\Models\\Pengguna', 19, 'auth-token', '468bc0c322cc65207ac654f0bf67ce2494e769b128d38bd900ca3a3e0572368e', '[\"*\"]', '2025-09-23 04:18:32', NULL, '2025-09-23 04:18:06', '2025-09-23 04:18:32'),
(37, 'App\\Models\\Pengguna', 19, 'auth-token', '14917196d3b085b752f0b270cbfbfa8b454d15f772f07385c6c9f6df353777f9', '[\"*\"]', NULL, NULL, '2025-09-23 04:22:41', '2025-09-23 04:22:41'),
(38, 'App\\Models\\Pengguna', 19, 'auth-token', '718fc8e32417360c6a1486a1fb0c68790193924b7c76921498d5dc6e34e3a09d', '[\"*\"]', NULL, NULL, '2025-09-23 04:22:47', '2025-09-23 04:22:47'),
(39, 'App\\Models\\Pengguna', 19, 'auth-token', '3bda2617f3cbbab0b90b014fb69398845fde47b412495718b305f310effd9867', '[\"*\"]', NULL, NULL, '2025-09-23 04:22:48', '2025-09-23 04:22:48'),
(40, 'App\\Models\\Pengguna', 20, 'auth-token', '45ec09224cffba9d2688010be7a887f13ce9740736609faa1dc413c7457ccf5a', '[\"*\"]', NULL, NULL, '2025-09-23 04:23:34', '2025-09-23 04:23:34'),
(41, 'App\\Models\\Pengguna', 19, 'auth-token', '1e523ede3d604be95188ab2889336a7740b3873b70ebaa32a9a4256a34ff4beb', '[\"*\"]', NULL, NULL, '2025-09-23 04:25:08', '2025-09-23 04:25:08'),
(42, 'App\\Models\\Pengguna', 21, 'auth-token', '94a5609f4eff1de672335c8633008df20aad4ffb9f82160d8358d0c9fb14b8fa', '[\"*\"]', NULL, NULL, '2025-09-23 04:55:31', '2025-09-23 04:55:31'),
(43, 'App\\Models\\Pengguna', 21, 'auth-token', 'edd2e4ba399621e2a6a0c9cf2c1fcbcc22ddf704ad932e0e62dd184fbefc2fd3', '[\"*\"]', '2025-09-23 05:01:29', NULL, '2025-09-23 04:55:44', '2025-09-23 05:01:29'),
(44, 'App\\Models\\Pengguna', 21, 'auth-token', '000e33fcea7a79c76a2199648678949d7cccb007da31750f2c3615f9c5931f69', '[\"*\"]', '2025-09-23 06:43:13', NULL, '2025-09-23 05:01:48', '2025-09-23 06:43:13'),
(45, 'App\\Models\\Pengguna', 21, 'auth-token', '06fed2579724004a27d909b72c93da2ce7c71110b4db52e623458e471b181500', '[\"*\"]', '2025-09-23 06:47:06', NULL, '2025-09-23 06:43:33', '2025-09-23 06:47:06'),
(46, 'App\\Models\\Pengguna', 21, 'auth-token', 'cb829e3d11ba3ebfc96189391bc53902ffc89b156efc9ca602bc85074c5159b4', '[\"*\"]', NULL, NULL, '2025-09-23 06:48:20', '2025-09-23 06:48:20'),
(47, 'App\\Models\\Pengguna', 21, 'auth-token', '44619d8c57fb07e7bdb2d0e81c98bc55e26bc388d794b13c2e728a4461e41768', '[\"*\"]', NULL, NULL, '2025-09-23 06:48:31', '2025-09-23 06:48:31'),
(48, 'App\\Models\\Pengguna', 21, 'auth-token', 'efb741bb0d8fbb8ab78af07a67e557556ba872cda42d91e43bd34306f49ac3a8', '[\"*\"]', NULL, NULL, '2025-09-23 06:48:39', '2025-09-23 06:48:39'),
(49, 'App\\Models\\Pengguna', 21, 'auth-token', 'a1ef95a345005e91e80667e79bf3f528e04e0f30d5750a918a14e7f34be558dd', '[\"*\"]', NULL, NULL, '2025-09-23 06:48:40', '2025-09-23 06:48:40'),
(50, 'App\\Models\\Pengguna', 21, 'auth-token', '7ccec00de5402685478cb029a7a822780a9fe971acb8fb5b9855b4aedc741e86', '[\"*\"]', NULL, NULL, '2025-09-23 06:48:41', '2025-09-23 06:48:41'),
(51, 'App\\Models\\Pengguna', 21, 'auth-token', '71837d744aba44ac1e6d3da2bf57f9edd55f9dd010c25881762eeb5326c77163', '[\"*\"]', NULL, NULL, '2025-09-23 06:48:43', '2025-09-23 06:48:43'),
(52, 'App\\Models\\Pengguna', 22, 'auth-token', 'e7d9808f6d620114fa478d1c3a4f94b5021dd9442928d712fac8b22e72261fe4', '[\"*\"]', NULL, NULL, '2025-09-23 06:49:01', '2025-09-23 06:49:01'),
(53, 'App\\Models\\Pengguna', 21, 'auth-token', 'c6dcbb2ea3f2d03631245702de818af1b1ef9cfd211d7a0757448cee4d821754', '[\"*\"]', '2025-09-23 06:51:58', NULL, '2025-09-23 06:51:56', '2025-09-23 06:51:58'),
(54, 'App\\Models\\Pengguna', 22, 'auth-token', '3153ab1a748ee1f72cd6455510fa73a8899b51ebd80b535037382b45ab3714ad', '[\"*\"]', '2025-09-23 06:52:12', NULL, '2025-09-23 06:52:10', '2025-09-23 06:52:12'),
(55, 'App\\Models\\Pengguna', 21, 'auth-token', 'c186335c4517185eab0f9e2268fbb3b0e3bf176193e1383aa73ddebae34ba006', '[\"*\"]', NULL, NULL, '2025-09-23 06:54:09', '2025-09-23 06:54:09'),
(56, 'App\\Models\\Pengguna', 21, 'auth-token', '689034c48b4e0bf42e762ba58fb7c1d861389a4ac64a1201c207bce5bf04732d', '[\"*\"]', NULL, NULL, '2025-09-23 06:54:13', '2025-09-23 06:54:13'),
(57, 'App\\Models\\Pengguna', 21, 'auth-token', '273656d47fe2f947020cffd59f8163f04e5958fb627c7ba390ed71900d481de3', '[\"*\"]', NULL, NULL, '2025-09-23 06:54:14', '2025-09-23 06:54:14'),
(58, 'App\\Models\\Pengguna', 21, 'auth-token', '6f46c315692c3e3b67ba2a980636943e1e17b59b43e5965e33b64201afe18ca0', '[\"*\"]', NULL, NULL, '2025-09-23 06:54:15', '2025-09-23 06:54:15'),
(59, 'App\\Models\\Pengguna', 21, 'auth-token', 'ea4ccc63438a6f7db89976b9c0295920120d3e4b4e4d455b8ed1866b3f682532', '[\"*\"]', NULL, NULL, '2025-09-23 06:54:17', '2025-09-23 06:54:17'),
(60, 'App\\Models\\Pengguna', 21, 'auth-token', '09b065ccde6c0651f00a8c6e2255c99820668a449209d27f0c376a47b65d5d26', '[\"*\"]', NULL, NULL, '2025-09-23 06:54:18', '2025-09-23 06:54:18'),
(61, 'App\\Models\\Pengguna', 21, 'auth-token', '404f7c10e6630edc40a6961d75fbb7f16a4a15e98389962c6b0e54a6b17cbf15', '[\"*\"]', NULL, NULL, '2025-09-23 06:54:19', '2025-09-23 06:54:19'),
(62, 'App\\Models\\Pengguna', 21, 'auth-token', '86984c6d3cc83415b0239a6803d544dfda44b363310d9cbdc3e981781e7f1192', '[\"*\"]', NULL, NULL, '2025-09-23 06:54:21', '2025-09-23 06:54:21'),
(63, 'App\\Models\\Pengguna', 21, 'auth-token', '9d24818248f82f30e34068cc08dab1ae8caa080fc5970433cd6019b7474e2a63', '[\"*\"]', NULL, NULL, '2025-09-23 06:54:22', '2025-09-23 06:54:22'),
(64, 'App\\Models\\Pengguna', 21, 'auth-token', '112ab5a0f15e9cb70b4115c13525e6bea3b8f97ccc351e565c8afc950b65fb8c', '[\"*\"]', NULL, NULL, '2025-09-23 06:54:23', '2025-09-23 06:54:23'),
(65, 'App\\Models\\Pengguna', 21, 'auth-token', '89cdaed0a1efbdc8b24afbc4fc1974e3e99dc6ef3473ed46d65fc2116fbdf3f4', '[\"*\"]', NULL, NULL, '2025-09-23 06:54:25', '2025-09-23 06:54:25'),
(66, 'App\\Models\\Pengguna', 21, 'auth-token', 'f17465a87055843e7d5a5b9e7907c62313b4ce025a2bb639318c34b542b721a0', '[\"*\"]', NULL, NULL, '2025-09-23 06:54:26', '2025-09-23 06:54:26'),
(67, 'App\\Models\\Pengguna', 21, 'auth-token', '86f256f930148e88113b89088e5178f5cc8639fb9d2a95ad0ae29d60d87ae2fe', '[\"*\"]', NULL, NULL, '2025-09-23 06:55:14', '2025-09-23 06:55:14'),
(68, 'App\\Models\\Pengguna', 21, 'auth-token', '96e6e2dc95e3b787955b88d57b9a358f24b411d8c63ae49b89c3b069307eb9cf', '[\"*\"]', '2025-09-23 06:59:45', NULL, '2025-09-23 06:59:42', '2025-09-23 06:59:45'),
(69, 'App\\Models\\Pengguna', 23, 'auth-token', 'a2cf3bc818218e27688632ecb3cdc52163a0f5033dfe9d7c7b52ed8b53718005', '[\"*\"]', NULL, NULL, '2025-09-23 07:00:11', '2025-09-23 07:00:11'),
(70, 'App\\Models\\Pengguna', 23, 'auth-token', '8ac5bb1233c8e7fd0070d7680910d082cb1ee38eba2b405a496d31569e60bcc6', '[\"*\"]', NULL, NULL, '2025-09-23 07:01:04', '2025-09-23 07:01:04'),
(71, 'App\\Models\\Pengguna', 21, 'auth-token', '4b068d1029b8813cf57aeab96d6e168810cf07da33713533d9954d97a169a28d', '[\"*\"]', '2025-09-23 07:01:49', NULL, '2025-09-23 07:01:46', '2025-09-23 07:01:49'),
(72, 'App\\Models\\Pengguna', 22, 'auth-token', '2e6ce5a9e79d4ce3177f384ce2d798ba2a6736a00abe8e2a9bed3550aa09e653', '[\"*\"]', '2025-09-23 07:02:12', NULL, '2025-09-23 07:02:10', '2025-09-23 07:02:12'),
(73, 'App\\Models\\Pengguna', 23, 'auth-token', 'b17132a8e58602895a14e4d460a3d574eead54231e0d679ab24b789b9381a876', '[\"*\"]', '2025-09-23 07:02:54', NULL, '2025-09-23 07:02:26', '2025-09-23 07:02:54'),
(81, 'App\\Models\\Pengguna', 23, 'auth-token', '3e6ab3c36c0d6fbf33284875bcd299bdaf808e1ac01e5efaf1cf09461b18d475', '[\"*\"]', NULL, NULL, '2025-09-23 07:51:15', '2025-09-23 07:51:15'),
(83, 'App\\Models\\Pengguna', 24, 'auth-token', '0854fc48c51d11ea7b839b41a2bf4ffa60a37be629cde8596c3fb66957ef05d1', '[\"*\"]', NULL, NULL, '2025-09-23 09:00:29', '2025-09-23 09:00:29'),
(84, 'App\\Models\\Pengguna', 24, 'auth-token', '955e542c5b043d1424546bb59d6313b775a044008fbf017cad406c54e820a7ab', '[\"*\"]', '2025-09-23 09:05:57', NULL, '2025-09-23 09:00:54', '2025-09-23 09:05:57'),
(85, 'App\\Models\\Pengguna', 24, 'auth-token', 'cac6cd30ed5ebd04ad7b9e13a684ffa9c15fd75d17c9ce0149d7d423a059ed37', '[\"*\"]', NULL, NULL, '2025-09-23 09:05:25', '2025-09-23 09:05:25'),
(86, 'App\\Models\\Pengguna', 25, 'auth-token', 'a5dcdc58d7bf168d987bce1358a084fd7c98b3fe7b110d22238b5e10ec2c381a', '[\"*\"]', NULL, NULL, '2025-09-23 09:12:26', '2025-09-23 09:12:26'),
(87, 'App\\Models\\Pengguna', 25, 'auth-token', 'e0e1d41f937ecd3fc357c06de155935958f44b4988b0522b850f6c8180ba59da', '[\"*\"]', '2025-09-23 09:15:03', NULL, '2025-09-23 09:12:36', '2025-09-23 09:15:03'),
(90, 'App\\Models\\Pengguna', 26, 'auth-token', '883e547f366076f699b1af97a99bad8f0fe0f1254b90afeb0f04a870acb546de', '[\"*\"]', NULL, NULL, '2025-09-23 16:18:25', '2025-09-23 16:18:25'),
(91, 'App\\Models\\Pengguna', 26, 'auth-token', '1ed8414ebd3fd9fb36a8142663b72f26407491f900b3f464c080e51e8dda6637', '[\"*\"]', '2025-09-23 16:34:32', NULL, '2025-09-23 16:18:46', '2025-09-23 16:34:32'),
(95, 'App\\Models\\Pengguna', 27, 'auth-token', '5fe3f28773b9f347afe03b5f16d258a1aa43a9a449fa2701ec8b4fb37e27e355', '[\"*\"]', NULL, NULL, '2025-09-23 16:57:12', '2025-09-23 16:57:12'),
(96, 'App\\Models\\Pengguna', 27, 'auth-token', '8013754a387b423b51f68985dfd20b60918a572cb0018842d31ec80203a52457', '[\"*\"]', '2025-09-23 17:03:44', NULL, '2025-09-23 16:57:23', '2025-09-23 17:03:44'),
(97, 'App\\Models\\Pengguna', 28, 'auth-token', 'fe0f66549876e15137510cff11b4c1b83b0b1589de2b07d1eea967337e1ac030', '[\"*\"]', NULL, NULL, '2025-09-23 22:39:33', '2025-09-23 22:39:33'),
(98, 'App\\Models\\Pengguna', 29, 'auth-token', '7dce95bb3cd6d9a4fc3ebaef14061ecaeb3cd5db75eb435b6be06ab40d136e4e', '[\"*\"]', NULL, NULL, '2025-09-24 08:34:55', '2025-09-24 08:34:55'),
(99, 'App\\Models\\Pengguna', 29, 'auth-token', 'ab151f6cfb9f5720bbf8a0e66f08301f892216ca625e599648972dad4dfb28b9', '[\"*\"]', NULL, NULL, '2025-09-24 08:35:35', '2025-09-24 08:35:35'),
(100, 'App\\Models\\Pengguna', 29, 'auth-token', 'eec4445259723ad7843bbf28ef00d9fd84ac16f01cbe442ff57c3b4c56a86bbb', '[\"*\"]', NULL, NULL, '2025-09-24 08:36:23', '2025-09-24 08:36:23'),
(102, 'App\\Models\\Pengguna', 30, 'auth-token', '7aad5261a0a6f2cb39ec1ecfb2599a4ab1f93f61ee98ade30aef3f107f0d6f23', '[\"*\"]', NULL, NULL, '2025-09-24 08:44:22', '2025-09-24 08:44:22'),
(105, 'App\\Models\\Pengguna', 31, 'auth-token', 'aeadde8ede1c37fb4219a151bf6aac1443b32aa11668e4f438f148620de05866', '[\"*\"]', NULL, NULL, '2025-09-25 06:36:04', '2025-09-25 06:36:04'),
(106, 'App\\Models\\Pengguna', 31, 'auth-token', '77b1fe34a63858391b14317e609679bc83cfce12c222fea434be069b0e77d175', '[\"*\"]', NULL, NULL, '2025-09-25 06:36:13', '2025-09-25 06:36:13'),
(107, 'App\\Models\\Pengguna', 31, 'auth-token', '6ba04259761c668f824c403b64d61aaa3d5eaa856aa770e2008d5694e64efc42', '[\"*\"]', NULL, NULL, '2025-09-25 06:49:26', '2025-09-25 06:49:26'),
(108, 'App\\Models\\Pengguna', 31, 'auth-token', '4ade151b660c0e0cbda885648547d61296e983d47d7dd0c94e79ca4191f754e9', '[\"*\"]', '2025-09-25 07:04:34', NULL, '2025-09-25 07:01:37', '2025-09-25 07:04:34'),
(109, 'App\\Models\\Pengguna', 32, 'auth-token', '00c413102f27da1312363b8b87634021fe11c58689e2dc6a12c4460af4ab2666', '[\"*\"]', NULL, NULL, '2025-09-25 07:08:15', '2025-09-25 07:08:15'),
(110, 'App\\Models\\Pengguna', 32, 'auth-token', '198ed1e28dc81a8433663faeebd96adf815575b1e718c69910a40e417a51c6b2', '[\"*\"]', '2025-09-25 07:49:11', NULL, '2025-09-25 07:08:40', '2025-09-25 07:49:11'),
(111, 'App\\Models\\Pengguna', 32, 'auth-token', '00a73e3182e8123ea9d2e612243318d9f69ed7bb679f407dba9c1ab7e1cff376', '[\"*\"]', '2025-09-25 08:04:13', NULL, '2025-09-25 07:49:32', '2025-09-25 08:04:13'),
(112, 'App\\Models\\Pengguna', 32, 'auth-token', '6b063bc55fdef13ed40fa8a74d189d1743de83907cae56c612ec260ee2c30a5c', '[\"*\"]', '2025-09-25 08:16:28', NULL, '2025-09-25 08:04:36', '2025-09-25 08:16:28'),
(113, 'App\\Models\\Pengguna', 32, 'auth-token', '7625241e5d272128474567573d75b7caa7e1f0c7ad2f7be893937ef39ef5aeba', '[\"*\"]', NULL, NULL, '2025-09-25 08:21:39', '2025-09-25 08:21:39'),
(114, 'App\\Models\\Pengguna', 32, 'auth-token', '528f9526dc4bd30b27dfc46f50c3161945a2b2b2041a0c810b68e2a641e8a41f', '[\"*\"]', '2025-09-25 09:43:17', NULL, '2025-09-25 08:21:57', '2025-09-25 09:43:17'),
(115, 'App\\Models\\Pengguna', 33, 'auth-token', '271aacd5ea1c9b6e1972595d19b74d27fc97627992d402c1656afa7991a40d97', '[\"*\"]', NULL, NULL, '2025-09-25 08:33:19', '2025-09-25 08:33:19'),
(116, 'App\\Models\\Pengguna', 33, 'auth-token', 'b4656cab132b2b022fdded53e902eadace49588e778b8ed9c4ac8f3b642fa052', '[\"*\"]', '2025-09-25 09:44:37', NULL, '2025-09-25 08:33:30', '2025-09-25 09:44:37');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('BnBWFaSZi2CaYiuWck1NGbANTmWUnGxQ7R6NoKgU', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTo4OntzOjY6Il90b2tlbiI7czo0MDoiUW1kNlBkWHJCWWlhZFlZTDVLcDBLMjZQZVE4Y3VsbG9mSW5SczJTWCI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjQzOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYWRtaW4vY2F0YXRhbi1zYW1wYWhzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MztzOjE3OiJwYXNzd29yZF9oYXNoX3dlYiI7czo2MDoiJDJ5JDEyJFlaWE9zcERlYlNFTzdDRUZQMy9TcGU1RTh0d0FIUExMT3BxMVRrYTZlY2dsOVAwd3VTRW1DIjtzOjY6InRhYmxlcyI7YToxOntzOjQwOiI0ZjRhNzFhZThiMTdiNDY5MzBmNWM2Mjk3YTMyNjc3ZF9jb2x1bW5zIjthOjExOntpOjA7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6MTM6InBlbmdndW5hLm5hbWEiO3M6NToibGFiZWwiO3M6ODoiUGVuZ2d1bmEiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9aToxO2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjE0OiJrZWNhbWF0YW4ubmFtYSI7czo1OiJsYWJlbCI7czo5OiJLZWNhbWF0YW4iO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9aToyO2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjE2OiJqZW5pc190ZXJkZXRla3NpIjtzOjU6ImxhYmVsIjtzOjEyOiJKZW5pcyBTYW1wYWgiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9aTozO2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjIzOiJ2b2x1bWVfdGVyZGV0ZWtzaV9saXRlciI7czo1OiJsYWJlbCI7czoxMDoiVm9sdW1lIChMKSI7czo4OiJpc0hpZGRlbiI7YjowO3M6OToiaXNUb2dnbGVkIjtiOjE7czoxMjoiaXNUb2dnbGVhYmxlIjtiOjA7czoyNDoiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjtOO31pOjQ7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6ODoiYmVyYXRfa2ciO3M6NToibGFiZWwiO3M6MTA6IkJlcmF0IChrZykiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9aTo1O2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjk6ImZvdG9fcGF0aCI7czo1OiJsYWJlbCI7czo0OiJGb3RvIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fWk6NjthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czoxMzoid2FrdHVfc2V0b3JhbiI7czo1OiJsYWJlbCI7czoxMToiV2FrdHUgU2V0b3IiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9aTo3O2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjEzOiJpc19kaXZhbGlkYXNpIjtzOjU6ImxhYmVsIjtzOjg6IlZhbGlkYXNpIjtzOjg6ImlzSGlkZGVuIjtiOjA7czo5OiJpc1RvZ2dsZWQiO2I6MTtzOjEyOiJpc1RvZ2dsZWFibGUiO2I6MDtzOjI0OiJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiO047fWk6ODthOjc6e3M6NDoidHlwZSI7czo2OiJjb2x1bW4iO3M6NDoibmFtZSI7czoxNjoicG9pbnRzX2RpYmVyaWthbiI7czo1OiJsYWJlbCI7czo2OiJQb2ludHMiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjoxO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjowO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7Tjt9aTo5O2E6Nzp7czo0OiJ0eXBlIjtzOjY6ImNvbHVtbiI7czo0OiJuYW1lIjtzOjEwOiJjcmVhdGVkX2F0IjtzOjU6ImxhYmVsIjtzOjY6IkRpYnVhdCI7czo4OiJpc0hpZGRlbiI7YjowO3M6OToiaXNUb2dnbGVkIjtiOjA7czoxMjoiaXNUb2dnbGVhYmxlIjtiOjE7czoyNDoiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjtiOjE7fWk6MTA7YTo3OntzOjQ6InR5cGUiO3M6NjoiY29sdW1uIjtzOjQ6Im5hbWUiO3M6MTA6InVwZGF0ZWRfYXQiO3M6NToibGFiZWwiO3M6MTA6IkRpcGVyYmFydWkiO3M6ODoiaXNIaWRkZW4iO2I6MDtzOjk6ImlzVG9nZ2xlZCI7YjowO3M6MTI6ImlzVG9nZ2xlYWJsZSI7YjoxO3M6MjQ6ImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI7YjoxO319fXM6ODoiZmlsYW1lbnQiO2E6MDp7fX0=', 1758823628),
('wShlBsDCQgA8XKQnXqJvJvIFGaEWkO8yvJ9RrqZr', NULL, '127.0.0.1', 'PostmanRuntime/7.47.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZkRJNXVsenNQNUVWNURFam9yeVdZc3FxYk5kdEo4a3dITTZlaWt0NiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1758816370);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','peneliti') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'peneliti',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Test User', 'test@example.com', '2025-09-19 04:30:22', '$2y$12$YIbJ9KrYdXOQEV9ZQR1JUOFbkX7UKUsCFifaTOrKesQpSkJYNKKz.', 'peneliti', 'Nf71x73eze', '2025-09-19 04:30:22', '2025-09-19 04:30:22'),
(2, 'Peneliti EcoSort', 'peneliti@ecosort.com', NULL, '$2y$12$qH39tye6RMNU5blXE56NW.XGOrwp8lXs7O219AdgQGiaDDY4NI8MO', 'peneliti', NULL, '2025-09-19 04:33:11', '2025-09-22 04:31:35'),
(3, 'Admin EcoSort', 'admin@ecosort.com', NULL, '$2y$12$YZXOspDebSEO7CEFP3/Spe5E8twAHPLLOpq1Tka6ecgl9P0wuSEmC', 'admin', NULL, '2025-09-19 04:33:11', '2025-09-22 04:31:35');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `avatar_profil`
--
ALTER TABLE `avatar_profil`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `catatan_sampahs`
--
ALTER TABLE `catatan_sampahs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `catatan_sampahs_kecamatan_id_foreign` (`kecamatan_id`),
  ADD KEY `catatan_sampahs_pengguna_id_foreign` (`pengguna_id`);

--
-- Indexes for table `dataset_sampahs`
--
ALTER TABLE `dataset_sampahs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `dataset_sampahs_uploaded_by_foreign` (`uploaded_by`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jenis_sampahs`
--
ALTER TABLE `jenis_sampahs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kecamatans`
--
ALTER TABLE `kecamatans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `penggunas`
--
ALTER TABLE `penggunas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `penggunas_email_unique` (`email`),
  ADD KEY `penggunas_kecamatan_id_foreign` (`kecamatan_id`),
  ADD KEY `penggunas_avatar_profil_id_foreign` (`avatar_profil_id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `avatar_profil`
--
ALTER TABLE `avatar_profil`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `catatan_sampahs`
--
ALTER TABLE `catatan_sampahs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=85;

--
-- AUTO_INCREMENT for table `dataset_sampahs`
--
ALTER TABLE `dataset_sampahs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jenis_sampahs`
--
ALTER TABLE `jenis_sampahs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kecamatans`
--
ALTER TABLE `kecamatans`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `penggunas`
--
ALTER TABLE `penggunas`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=117;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `catatan_sampahs`
--
ALTER TABLE `catatan_sampahs`
  ADD CONSTRAINT `catatan_sampahs_kecamatan_id_foreign` FOREIGN KEY (`kecamatan_id`) REFERENCES `kecamatans` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `catatan_sampahs_pengguna_id_foreign` FOREIGN KEY (`pengguna_id`) REFERENCES `penggunas` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `dataset_sampahs`
--
ALTER TABLE `dataset_sampahs`
  ADD CONSTRAINT `dataset_sampahs_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `penggunas`
--
ALTER TABLE `penggunas`
  ADD CONSTRAINT `penggunas_avatar_profil_id_foreign` FOREIGN KEY (`avatar_profil_id`) REFERENCES `avatar_profil` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `penggunas_kecamatan_id_foreign` FOREIGN KEY (`kecamatan_id`) REFERENCES `kecamatans` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
