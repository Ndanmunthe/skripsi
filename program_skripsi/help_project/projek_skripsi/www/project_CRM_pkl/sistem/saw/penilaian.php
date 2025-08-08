<?php
mysqli_query($server, "DELETE FROM penilaian_saw");

// Memasukkan total pembelian sebagai nilai untuk kriteria Total Pembelian (id_kriteria = 1)
mysqli_query($server, "
    INSERT INTO penilaian_saw (id_alternatif, id_kriteria, nilai)
SELECT 
    a.id_alternatif,
    1,
    SUM(o.total)
FROM orders o
JOIN alternatif_saw a
ON LPAD(CAST(SUBSTRING(o.id_member, 4) AS UNSIGNED), 8, '0') = LPAD(a.id_alternatif, 8, '0')
GROUP BY a.id_alternatif;
");

// Memasukkan jumlah transaksi sebagai nilai untuk kriteria Frekuensi Transaksi (id_kriteria = 2)
mysqli_query($server, "
    INSERT INTO penilaian_saw (id_alternatif, id_kriteria, nilai)
SELECT 
    a.id_alternatif,
    2,  
    COUNT(o.id_order)
FROM orders o
JOIN alternatif_saw a
ON LPAD(CAST(SUBSTRING(o.id_member, 4) AS UNSIGNED), 8, '0') = LPAD(a.id_alternatif, 8, '0')
GROUP BY a.id_alternatif;
");

// Memasukkan total item sebagai nilai untuk kriteria Total Item (id_kriteria = 3)
mysqli_query($server, "
    INSERT INTO penilaian_saw (id_alternatif, id_kriteria, nilai)
SELECT 
    a.id_alternatif,
    3,
    SUM(oi.jumlah_order)
FROM orders_items oi
JOIN orders o ON oi.id_order = o.id_order
JOIN alternatif_saw a
ON LPAD(CAST(SUBSTRING(o.id_member, 4) AS UNSIGNED), 8, '0') = LPAD(a.id_alternatif, 8, '0')
GROUP BY a.id_alternatif;
");

// Query untuk menampilkan data penilaian
$query = "SELECT p.id_penilaian, a.nama, k.nama_kriteria, p.nilai 
          FROM penilaian_saw p
          JOIN alternatif_saw a ON p.id_alternatif = a.id_alternatif
          JOIN kriteria_saw k ON p.id_kriteria = k.id_kriteria";
$result = mysqli_query($server, $query);
?>

<h2>Data Penilaian</h2>
<table border="1">
    <tr>
        <th>ID Penilaian</th>
        <th>Nama Member</th>
        <th>Nama Kriteria</th>
        <th>Nilai</th>
    </tr>
    <?php while ($row = mysqli_fetch_assoc($result)) { ?>
    <tr>
    <td><?= htmlspecialchars($row['id_penilaian']); ?></td>
    <td><?= htmlspecialchars($row['nama']); ?></td>
    <td><?= htmlspecialchars($row['nama_kriteria']); ?></td>
    <td><?= htmlspecialchars($row['nilai']); ?></td>
    </tr>
    <?php } ?>
</table>
