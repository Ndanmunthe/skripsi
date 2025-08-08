<?php
// Koneksi ke database
$host = "localhost";
$user = "root";
$pass = "";
$db = "mahkota_sport";
$server = mysqli_connect($host, $user, $pass, $db) or die("Gagal koneksi ke server!");

// Mengambil data total order
$query_orders = "SELECT id_produk, SUM(jumlah_order) AS total_order FROM orders_items GROUP BY id_produk";
$result_orders = mysqli_query($server, $query_orders);

// Mengambil data produk
$query_produk = "SELECT id_produk, nama_produk, harga, stok FROM produk";
$result_produk = mysqli_query($server, $query_produk);

// Menggabungkan data
$produk_data = array();
while ($row = mysqli_fetch_assoc($result_produk)) {
    $produk_data[$row['id_produk']] = array(
        'nama_produk' => $row['nama_produk'],
        'harga' => $row['harga'],
        'stok' => $row['stok'],
        'total_order' => 0
);
}

// Menambahkan total order ke produk
while ($row = mysqli_fetch_assoc($result_orders)) {
    if (isset($produk_data[$row['id_produk']])) {
        $produk_data[$row['id_produk']]['total_order'] = $row['total_order'];
    }
}

// Menyimpan data produk
$produk = array_values($produk_data);

// Kriteria dan bobot
$kriteria = ['harga', 'stok', 'total_order'];
$bobot = [0.4, 0.3, 0.3];

// Matriks keputusan
$matriks_keputusan = [];
foreach ($produk as $item) {
    $matriks_keputusan[] = [
        $item['harga'],
        $item['stok'],
        $item['total_order']
    ];
}

// Normalisasi matriks
$normalisasi = [];
foreach ($matriks_keputusan as $row) {
    $normalisasi_row = [];
    foreach ($row as $index => $value) {
        $normalisasi_row[] = $value / max(array_column($matriks_keputusan, $index));
    }
    $normalisasi[] = $normalisasi_row;
}

// Menghitung nilai preferensi
$nilai_preferensi = [];
foreach ($normalisasi as $row) {
    $v = 0;
    foreach ($row as $index => $value) {
        $v += $value * $bobot[$index];
    }
    $nilai_preferensi[] = $v;
}

// Menentukan hasil akhir
$produk_hasil = [];
foreach ($produk as $index => $item) {
    $produk_hasil[] = [
        'nama_produk' => $item['nama_produk'],
        'nilai_preferensi' => $nilai_preferensi[$index]
    ];
}

// Mengurutkan hasil berdasarkan nilai preferensi
usort($produk_hasil, function($a, $b) {
    return $b['nilai_preferensi'] <=> $a['nilai_preferensi'];
});
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hasil Penilaian Produk</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-5">
    <h2>Hasil Penilaian Produk</h2>
    <table class="table table-bordered">
        <thead>
            <tr>
                <th>Nama Produk</th>
                <th>Nilai Preferensi (V)</th>
            </tr>
        </thead>
        <tbody>
            <?php foreach ($produk_hasil as $item): ?>
                <tr>
                    <td><?php echo $item['nama_produk']; ?></td>
                    <td><?php echo number_format($item['nilai_preferensi'], 4); ?></td>
                </tr>
            <?php endforeach; ?>
        </tbody>
    </table>
</div>
</body>
</html>