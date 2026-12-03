-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 03 Des 2026 pada 22.46
-- Versi server: 10.11.16-MariaDB
-- Versi PHP: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `laundritify`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `layanan`
--

CREATE TABLE `layanan` (
  `id_layanan` int(11) NOT NULL,
  `nama_layanan` varchar(100) NOT NULL,
  `deskripsi` text NOT NULL,
  `harga` decimal(12,2) NOT NULL,
  `satuan` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengguna`
--

CREATE TABLE `pengguna` (
  `id_pengguna` int(11) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `nomor_hp` varchar(12) NOT NULL,
  `alamat` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pengguna`
--

INSERT INTO `pengguna` (`id_pengguna`, `nama_lengkap`, `username`, `password`, `email`, `nomor_hp`, `alamat`) VALUES
(1, 'Mychele Gracesita', 'chellvalier', 'amjad', 'chell@gmail.com', '81234567', 'jalan fleeting time'),
(3, 'Amjad Faiq', 'amjadewa', 'micel', 'amjadewa@gmail.com', '082753986206', 'Jalan Winter Crown');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pesanan`
--

CREATE TABLE `pesanan` (
  `id_pesanan` int(11) NOT NULL,
  `kode_pesanan` varchar(30) NOT NULL,
  `id_pengguna` int(11) NOT NULL,
  `tanggal_pesanan` datetime NOT NULL,
  `jenis_layanan` varchar(50) NOT NULL,
  `berat` decimal(8,2) DEFAULT NULL,
  `jumlah_item` int(11) DEFAULT NULL,
  `total_harga` decimal(12,2) NOT NULL,
  `status_pesanan` varchar(30) NOT NULL,
  `ongkir` decimal(12,2) NOT NULL DEFAULT 0.00,
  `metode_pengambilan` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pesanan`
--

INSERT INTO `pesanan` (`id_pesanan`, `kode_pesanan`, `id_pengguna`, `tanggal_pesanan`, `jenis_layanan`, `berat`, `jumlah_item`, `total_harga`, `status_pesanan`, `ongkir`, `metode_pengambilan`) VALUES
(1, 'ORDC08FA63C', 1, '2026-12-03 04:29:05', 'Laundry Kiloan', 2.00, NULL, 16000.00, 'Lunas', 10000.00, 'Antar Jemput'),
(2, 'ORD9595199E', 3, '2026-12-03 06:30:39', 'Laundry Kiloan', 3.00, NULL, 24000.00, 'Lunas', 10000.00, 'Antar Jemput'),
(5, 'ORDFE98F049', 1, '2026-12-03 08:11:15', 'Laundry Express', 2.00, NULL, 24000.00, 'Lunas', 10000.00, 'Antar Jemput'),
(6, 'ORD342A61B1', 1, '2026-12-03 08:15:04', 'Laundry Kiloan', 3.00, NULL, 24000.00, 'Lunas', 0.00, 'Pick Up'),
(7, 'ORDE6B8FA71', 3, '2026-12-03 08:26:38', 'Laundry Kiloan', 4.00, NULL, 32000.00, 'Lunas', 10000.00, 'Antar Jemput'),
(8, 'ORDA5091FA9', 1, '2026-12-04 04:38:30', 'Laundry Kiloan', 4.00, NULL, 32000.00, 'Lunas', 10000.00, 'Antar Jemput'),
(9, 'ORD41C1FD9A', 3, '2026-12-04 04:41:48', 'Bedcover Single', NULL, 2, 60000.00, 'Menunggu', 0.00, 'Pick Up');

-- --------------------------------------------------------

--
-- Struktur dari tabel `transaksi`
--

CREATE TABLE `transaksi` (
  `id_transaksi` int(11) NOT NULL,
  `id_pesanan` int(11) NOT NULL,
  `kode_transaksi` varchar(30) NOT NULL,
  `tanggal_transaksi` datetime NOT NULL,
  `nama_pelanggan` varchar(100) NOT NULL,
  `metode_pembayaran` varchar(50) NOT NULL,
  `total_harga` decimal(12,2) NOT NULL,
  `jumlah_bayar` decimal(12,2) NOT NULL,
  `kembalian` decimal(12,2) NOT NULL,
  `status_transaksi` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `transaksi`
--

INSERT INTO `transaksi` (`id_transaksi`, `id_pesanan`, `kode_transaksi`, `tanggal_transaksi`, `nama_pelanggan`, `metode_pembayaran`, `total_harga`, `jumlah_bayar`, `kembalian`, `status_transaksi`) VALUES
(1, 2, 'TRXEE61D15B', '2026-12-03 06:31:05', 'Amjad Faiq', 'Non Tunai', 34000.00, 34000.00, 0.00, 'Berhasil'),
(4, 5, 'TRXF9ADBF3E', '2026-12-03 08:11:20', 'Mychele Gracesita', 'Non Tunai', 34000.00, 34000.00, 0.00, 'Berhasil'),
(5, 6, 'TRX2F045703', '2026-12-03 08:15:14', 'Mychele Gracesita', 'Tunai', 24000.00, 30000.00, 6000.00, 'Berhasil'),
(6, 1, 'TRX13232674', '2026-12-03 08:23:30', 'Pelanggan Simulasi', 'Tunai', 45000.00, 50000.00, 5000.00, 'Berhasil'),
(7, 7, 'TRX5B682708', '2026-12-03 08:26:49', 'Amjad Faiq', 'Non Tunai', 42000.00, 42000.00, 0.00, 'Berhasil'),
(8, 8, 'TRX7030F68F', '2026-12-04 04:39:20', 'Mychele Gracesita', 'Tunai', 42000.00, 50000.00, 8000.00, 'Berhasil');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `layanan`
--
ALTER TABLE `layanan`
  ADD PRIMARY KEY (`id_layanan`);

--
-- Indeks untuk tabel `pengguna`
--
ALTER TABLE `pengguna`
  ADD PRIMARY KEY (`id_pengguna`);

--
-- Indeks untuk tabel `pesanan`
--
ALTER TABLE `pesanan`
  ADD PRIMARY KEY (`id_pesanan`),
  ADD KEY `id_pengguna` (`id_pengguna`);

--
-- Indeks untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD KEY `id_pesanan` (`id_pesanan`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `layanan`
--
ALTER TABLE `layanan`
  MODIFY `id_layanan` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pengguna`
--
ALTER TABLE `pengguna`
  MODIFY `id_pengguna` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `pesanan`
--
ALTER TABLE `pesanan`
  MODIFY `id_pesanan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id_transaksi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `pesanan`
--
ALTER TABLE `pesanan`
  ADD CONSTRAINT `pesanan_ibfk_1` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `transaksi_ibfk_1` FOREIGN KEY (`id_pesanan`) REFERENCES `pesanan` (`id_pesanan`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
