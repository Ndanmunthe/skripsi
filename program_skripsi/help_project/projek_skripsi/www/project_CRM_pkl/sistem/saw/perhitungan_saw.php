<?php
// Ambil semua data penilaian
$query = "SELECT p.id_alternatif, p.id_kriteria, p.nilai, k.bobot, k.tipe 
          FROM penilaian_saw p 
          JOIN kriteria_saw k ON p.id_kriteria = k.id_kriteria";
$result = mysqli_query($server, $query);

// Inisialisasi variabel
$max = [];
$min = [];
$nilai = [];
$bobot = [];
$tipe = [];

while ($row = mysqli_fetch_assoc($result)) {
    $id_alternatif = $row['id_alternatif'];
    $id_kriteria = $row['id_kriteria'];
    $nilai[$id_alternatif][$id_kriteria] = $row['nilai'];
    $bobot[$id_kriteria] = $row['bobot'];
    $tipe[$id_kriteria] = $row['tipe'];

    // Pastikan nilai tidak NULL
    if (!isset($max[$id_kriteria]) || $row['nilai'] > $max[$id_kriteria]) {
        $max[$id_kriteria] = $row['nilai'];
    }
    if (!isset($min[$id_kriteria]) || $row['nilai'] < $min[$id_kriteria]) {
        $min[$id_kriteria] = $row['nilai'];
    }
}

// Hitung normalisasi
$normalisasi = [];
foreach ($nilai as $id_alternatif => $kriteria) {
    foreach ($kriteria as $id_kriteria => $nilai_awal) {
        if ($max[$id_kriteria] == 0) {
            $normalisasi[$id_alternatif][$id_kriteria] = 0;
        } elseif ($tipe[$id_kriteria] == 'benefit') {
            $normalisasi[$id_alternatif][$id_kriteria] = $nilai_awal / $max[$id_kriteria];
        } elseif ($nilai_awal == 0) {
            $normalisasi[$id_alternatif][$id_kriteria] = 0;
        } else {
            $normalisasi[$id_alternatif][$id_kriteria] = $min[$id_kriteria] / $nilai_awal;
        }
    }
}

// Tampilkan hasil normalisasi
echo "<h2>Hasil Normalisasi</h2>";
echo "<table border='1'>";
echo "<tr><th>ID Alternatif</th>";
foreach ($bobot as $id_kriteria => $nilai_bobot) {
    echo "<th>Kriteria " . htmlspecialchars($id_kriteria) . "</th>";
}
echo "</tr>";
foreach ($normalisasi as $id_alternatif => $kriteria) {
    echo "<tr><td>" . htmlspecialchars($id_alternatif) . "</td>";
    foreach ($kriteria as $id_kriteria => $nilai_norm) {
        echo "<td>" . number_format($nilai_norm, 4) . "</td>";
    }
    echo "</tr>";
}
echo "</table>";

// Hitung peringkat SAW
$hasil_saw = [];
foreach ($normalisasi as $id_alternatif => $kriteria) {
    $total_nilai = 0;
    foreach ($kriteria as $id_kriteria => $nilai_norm) {
        $total_nilai += $nilai_norm * $bobot[$id_kriteria];
    }
    $hasil_saw[$id_alternatif] = $total_nilai;
}

// Tampilkan hasil
arsort($hasil_saw);
?>

<h2>Hasil Perhitungan SAW</h2>
<table border="1">
    <tr>
        <th>ID Alternatif</th>
        <th>Nama Member</th>
        <th>Nilai Akhir</th>
    </tr>
    <?php foreach ($hasil_saw as $id_alternatif => $total_nilai) {
        $query = "SELECT nama FROM alternatif_saw WHERE id_alternatif = '$id_alternatif'";
        $result = mysqli_query($server, $query);
        $row = mysqli_fetch_assoc($result);
    ?>
    <tr>
        <td><?= htmlspecialchars($id_alternatif); ?></td>
        <td><?= htmlspecialchars($row['nama']); ?></td>
        <td><?= number_format($total_nilai, 4); ?></td>
    </tr>
    <?php } ?>
</table>
