<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    HALAMAN PENGADUAN
    <form action="proses-pengaduan.php" method="POST">
      <?php 
      $koneksi = mysqli_connect("localhost", "root", "", "ujikom_12rpl2_feby");
      $query = mysqli_query($koneksi,"SELECT * FROM `kategori`");
      ?>
      <select name = "nis">
        <?php while ($data = mysqli_fetch_assoc($query)) { ?>
          <option value="<?= $data ['nis']; ?>"><?= $data ['username']; ?></option>
          <?php } ?>
      <div>
      <label for="">Kategori:</label> <br>
        <select name="kategori" id="pilihan">
            <option value="Kelas">Fasilitas Kelas</option>
            <option value="Lingkungan">Likungan</option>
            <option value="Sanitasi">Sanitasi</option>
            <option value="Lainnya">Lainnya</option>
        </select>
      </div>

      <div>
      <label for="">Lokasi:</label> <br>
        <input type="text" name= "lokasi"/>
      </div>
      <div>
      <label for="">Keterangan:</label> <br>
        <textarea name="ket"></textarea>
      </div>
      <div>
      <label for="">Tanggal</label> <br>
        <input type="date" name= "tanggal"/>
      </div>
      <button>KIRIM</button>
    </form>
</body>
</html>