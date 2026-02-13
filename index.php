<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<style>
    *{
        text-decoration: none;

    }
    body{
        display: flex;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }
    h1{
        text-align: center;
    }
    .tombol{
        display: flex;
        justify-content: center;
        gap: 25px;

    } 
    .cari{
        background-color: rgb(255, 229, 142);
        border: none;
        width: 150px;
        height: 50px;
        border-radius: 10px;
        color: white;
    }
    .buat{
        background-color: rgb(135, 206, 250);
        border: none;
        width: 150px;
        height: 50px;
        border-radius: 10px;
        color: white;
    }
</style>
<body>
   <h1>SELAMAT DATANG DI WEBSITE PENGADUAN MUTU</h1>
   <br>
   <div class="tombol">
    <a href="cari-pengaduan.php"><button class="cari">Cari Pengaduan</button></a> 
    <a href="form-pengaduan.php"><button class="buat">Buat Pengaduan</button></a>
   </div>
</body>
</html>

<?php 
    session_start();
    