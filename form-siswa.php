<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    HALAMAN DATA SISWA
    <form action="koneksi-admin.php" method="POST">
      <div>
        <label for=""> NIS :</label> <br>
        <input type="text" name= "nis"/>
      </div>
      <div>
        <label for=""> Nama :</label> <br>
        <input type="text" name= "nama"/>
      </div>

      <div>
      <label for="">Kelas:</label> <br>
        <input type="text" name= "kelas"/>
      </div>
      <div>
      <label for="">password:</label> <br>
        <input type="text" name= "password"/>
      </div>
      <button>KIRIM</button>
    </form>
</body>
</html>