<?php
$kategori = $_POST ['kategori'];

$koneksi = mysqli_connect("localhost", "root", "", "ujikom_12rpl2_feby");

mysqli_query($koneksi , "INSERT INTO `kategori`(`ket_kategori`) VALUES ('$kategori')");
echo "$kategori";
