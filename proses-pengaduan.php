<?php
session_start();
$nis   = $_SESSION ['nis'];
$kategori  = $_POST ['kategori'];
$lokasi = $_POST ['lokasi'];
$keterangan = $_POST['ket'];
$tanggal = $_POST ['tanggal'];


$koneksi = mysqli_connect("localhost", "root", "", "ujikom_12rpl2_feby");

mysqli_query($koneksi , "INSERT INTO `input-asprirasi`(`id_pelaporan`, `nis`, `id_kategori`, `lokasi`, `ket`, `status`, `tanggal`, `feedback`) VALUES (NULL, '$nis', '2', '$lokasi', '$keterangan', 'Proses', '$tanggal', NULL)");

echo "$nis";
echo "$kategori";
echo "$lokasi";
echo "$keterangan";
echo "$tanggal";