<?php
$query = "SELECT * FROM kriteria_saw";
$result = mysqli_query($server, $query);
?>

<h2>Data Kriteria</h2>
<table border="1">
    <tr>
        <th>ID Kriteria</th>
        <th>Nama Kriteria</th>
        <th>Bobot</th>
        <th>Tipe</th>
    </tr>
    <?php while ($row = mysqli_fetch_assoc($result)) { ?>
    <tr>
        <td><?= $row['id_kriteria']; ?></td>
        <td><?= $row['nama_kriteria']; ?></td>
        <td><?= $row['bobot']; ?></td>
        <td><?= $row['tipe']; ?></td>
    </tr>
    <?php } ?>
</table>