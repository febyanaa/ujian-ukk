<?php
$nis  = $_POST ['nis'];
$nama = $_POST ['nama'];
$kelas = $_POST['kelas'];
$password = password_hash($_POST ['password'], PASSWORD_DEFAULT);

$koneksi = mysqli_connect("localhost", "root", "", "ujikom_12rpl2_feby");

mysqli_query($koneksi , "INSERT INTO `user`(`id`, `username`, `password`, `nis`, `kelas`, `role`) VALUES (NULL,'$nama','$password','$nis','$kelas','siswa')");

echo "$nis";
echo "$nama";
echo "$kelas";
echo "$password";