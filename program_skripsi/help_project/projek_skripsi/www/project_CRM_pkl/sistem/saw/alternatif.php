<?php
$query = "SELECT * FROM alternatif_saw";
$result = mysqli_query($server, $query);
?>

<h2>Data Alternatif</h2>
<table border="1">
    <tr>
        <th>ID Alternatif</th>
        <th>ID Member</th>
        <th>Nama Member</th>
    </tr>
    <?php while ($row = mysqli_fetch_assoc($result)) { ?>
    <tr>
        <td><?= $row['id_alternatif']; ?></td>
        <td><?= $row['id_member']; ?></td>
        <td><?= $row['nama']; ?></td>
    </tr>
    <?php } ?>
</table>