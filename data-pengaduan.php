<?php 
$koneksi = mysqli_connect("localhost", "root", "", "ujikom_12rpl2_feby");

$sql = "select * from `input-asprirasi`";

$query = mysqli_query($koneksi, $sql);

while($data = mysqli_fetch_array($query)) { ?>
    <p> Lokasi <?php echo $data['lokasi']; ?> </p>
    <p> Keterangan <?php echo $data['ket']; ?> </p>
    <p> status: <?php echo $data['status']; ?> </p>
    <hr />
<?php } ?>