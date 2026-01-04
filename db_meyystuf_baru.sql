-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 04 Jan 2026 pada 04.38
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_meyystuf_baru`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `carts`
--

CREATE TABLE `carts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `jumlah` int(11) NOT NULL DEFAULT 1,
  `session_id` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(10, '0001_01_01_000000_create_users_table', 1),
(11, '0001_01_01_000001_create_cache_table', 1),
(12, '0001_01_01_000002_create_jobs_table', 1),
(13, '2025_12_29_152010_create_products_table', 1),
(14, '2025_12_29_152035_create_transactions_table', 1),
(15, '2025_12_29_181736_add_kategori_to_products_table', 1),
(16, '2025_12_29_183200_create_carts_table', 1),
(17, '2025_12_29_193439_add_role_to_users_table', 1),
(18, '2025_12_29_195654_add_user_id_to_carts_table', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_produk` varchar(255) NOT NULL,
  `kategori` varchar(255) DEFAULT NULL,
  `gambar` varchar(255) NOT NULL,
  `harga` int(11) NOT NULL,
  `stok` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `products`
--

INSERT INTO `products` (`id`, `nama_produk`, `kategori`, `gambar`, `harga`, `stok`, `created_at`, `updated_at`) VALUES
(2, 'One Set', 'Pakaian', '1767491782.jpg', 300000, 35, '2026-01-03 18:56:22', '2026-01-03 20:04:29'),
(3, 'Celan Jeans', 'Pakaian', '1767491820.jpg', 210000, 55, '2026-01-03 18:57:00', '2026-01-03 20:04:29'),
(4, 'Set Aksesoris', 'Aksesoris', '1767491862.jpg', 190000, 45, '2026-01-03 18:57:42', '2026-01-03 20:04:29'),
(5, 'Sandal', 'Aksesoris', '1767491905.jpg', 190000, 55, '2026-01-03 18:58:25', '2026-01-03 20:04:29'),
(6, 'Tas Black', 'Aksesoris', '1767491942.jpg', 250000, 35, '2026-01-03 18:59:02', '2026-01-03 20:04:29'),
(7, 'Shirt', 'Pakaian', '1767491982.jpg', 100000, 25, '2026-01-03 18:59:42', '2026-01-03 20:04:29'),
(8, 'Pashmina', 'Pakaian', '1767492013.jpg', 150000, 30, '2026-01-03 19:00:13', '2026-01-03 20:04:29'),
(9, 'Topi', 'Aksesoris', '1767492046.jpg', 110000, 30, '2026-01-03 19:00:46', '2026-01-03 20:04:29');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_produk` varchar(255) NOT NULL,
  `total_harga` int(11) NOT NULL,
  `metode_bayar` varchar(255) NOT NULL,
  `metode_kirim` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `transactions`
--

INSERT INTO `transactions` (`id`, `nama_produk`, `total_harga`, `metode_bayar`, `metode_kirim`, `status`, `created_at`, `updated_at`) VALUES
(1, 'One Set', 300000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:03:15', '2026-01-03 19:03:15'),
(2, 'Celan Jeans', 210000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:03:15', '2026-01-03 19:03:15'),
(3, 'Set Aksesoris', 190000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:03:15', '2026-01-03 19:03:15'),
(4, 'Sandal', 190000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:03:15', '2026-01-03 19:03:15'),
(5, 'Tas Black', 250000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:03:15', '2026-01-03 19:03:15'),
(6, 'Shirt', 100000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:03:15', '2026-01-03 19:03:15'),
(7, 'Pashmina', 150000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:03:15', '2026-01-03 19:03:15'),
(8, 'Topi', 110000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:03:15', '2026-01-03 19:03:15'),
(9, 'One Set', 300000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:24:54', '2026-01-03 19:24:54'),
(10, 'Celan Jeans', 210000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:24:54', '2026-01-03 19:24:54'),
(11, 'Set Aksesoris', 190000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:24:54', '2026-01-03 19:24:54'),
(12, 'Sandal', 190000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:24:54', '2026-01-03 19:24:54'),
(13, 'Tas Black', 250000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:24:54', '2026-01-03 19:24:54'),
(14, 'Shirt', 100000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:24:54', '2026-01-03 19:24:54'),
(15, 'Pashmina', 150000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:24:54', '2026-01-03 19:24:54'),
(16, 'Topi', 110000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:24:54', '2026-01-03 19:24:54'),
(17, 'One Set', 300000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:25:51', '2026-01-03 19:25:51'),
(18, 'Celan Jeans', 210000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:25:51', '2026-01-03 19:25:51'),
(19, 'Set Aksesoris', 190000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:25:51', '2026-01-03 19:25:51'),
(20, 'Sandal', 190000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:25:51', '2026-01-03 19:25:51'),
(21, 'Tas Black', 250000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:25:51', '2026-01-03 19:25:51'),
(22, 'Shirt', 100000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:25:51', '2026-01-03 19:25:51'),
(23, 'Pashmina', 150000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:25:51', '2026-01-03 19:25:51'),
(24, 'Topi', 110000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:25:51', '2026-01-03 19:25:51'),
(25, 'One Set', 300000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:57:25', '2026-01-03 19:57:25'),
(26, 'Celan Jeans', 210000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:57:25', '2026-01-03 19:57:25'),
(27, 'Set Aksesoris', 190000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:57:25', '2026-01-03 19:57:25'),
(28, 'Sandal', 190000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:57:25', '2026-01-03 19:57:25'),
(29, 'Tas Black', 250000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:57:25', '2026-01-03 19:57:25'),
(30, 'Shirt', 100000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:57:25', '2026-01-03 19:57:25'),
(31, 'Pashmina', 150000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:57:25', '2026-01-03 19:57:25'),
(32, 'Topi', 110000, 'COD', 'Driver Online', 'Pending', '2026-01-03 19:57:25', '2026-01-03 19:57:25'),
(33, 'One Set', 300000, 'COD', 'Driver Online', 'Pending', '2026-01-03 20:04:29', '2026-01-03 20:04:29'),
(34, 'Celan Jeans', 210000, 'COD', 'Driver Online', 'Pending', '2026-01-03 20:04:29', '2026-01-03 20:04:29'),
(35, 'Set Aksesoris', 190000, 'COD', 'Driver Online', 'Pending', '2026-01-03 20:04:29', '2026-01-03 20:04:29'),
(36, 'Sandal', 190000, 'COD', 'Driver Online', 'Pending', '2026-01-03 20:04:29', '2026-01-03 20:04:29'),
(37, 'Tas Black', 250000, 'COD', 'Driver Online', 'Pending', '2026-01-03 20:04:29', '2026-01-03 20:04:29'),
(38, 'Shirt', 100000, 'COD', 'Driver Online', 'Pending', '2026-01-03 20:04:29', '2026-01-03 20:04:29'),
(39, 'Pashmina', 150000, 'COD', 'Driver Online', 'Pending', '2026-01-03 20:04:29', '2026-01-03 20:04:29'),
(40, 'Topi', 110000, 'COD', 'Driver Online', 'Pending', '2026-01-03 20:04:29', '2026-01-03 20:04:29');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'user',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `alamat` text DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `role`, `email_verified_at`, `password`, `alamat`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@gmail.com', 'admin', NULL, '$2y$12$nz2Vz0EKVLPaF8waSoxMT.asQSsNdHp9aZJ3tfENcYwt9PpXgGaVG', NULL, NULL, '2026-01-03 18:49:47', '2026-01-03 18:49:47'),
(2, 'Cinta', 'cinta@gmail.com', 'user', NULL, '$2y$12$nG1Dym0rHwBfq9kb3bAsPeuNacVwWBlXvJ4kAW5Un8mgRHk28RLeG', NULL, NULL, '2026-01-03 19:02:15', '2026-01-03 19:02:15'),
(3, 'Cintra', 'cintra@gmail.com', 'user', NULL, '$2y$12$oLjWLjvnEQ0KB6oZ4z6zrOwxgM20Ra.RhFfm.ZetK7xcdCLycfiVa', NULL, NULL, '2026-01-03 20:02:34', '2026-01-03 20:02:34');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carts_product_id_foreign` (`product_id`),
  ADD KEY `carts_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT untuk tabel `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
