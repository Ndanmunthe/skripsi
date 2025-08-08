<?php
require_once('includes/init.php');
$judul_page = 'Home';
require_once('template-parts/header.php');
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tabel Karyawan</title>
    <!-- Link ke Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
    <div class="container mt-5">
        <h3 class="text-center">Hasil Penilaian Karyawan PT. Perkebunan Nusantara IV Regional IV <br> Kebun Danau Kembar</h3>
        <table class="table table-striped table-bordered">
            <thead class="thead-dark">
                <tr>
                    <th>No</th>
                    <th>Nomor Induk Pegawai (NIP)</th>
                    <th>Nama Karyawan</th>
                    <th>Nilai Akhir</th>
                </tr>
            </thead>
            <tbody>
                <?php
                // Data karyawan
                $data_karyawan = [
                    [1, '2134212', 'Yurinaldi', 12],
                    [2, '2137689', 'Lentaria Simanjuntak', 3],
                    [3, '2187235', 'Herman Susilo', 1],
                    [4, '2176453', 'Ibrahim', 1],
                    [5, '2167432', 'Endang', 1],
                    [6, '2176092', 'Susilawati', 1],
                    [7, '2167098', 'Juliswar', 1],
                    [8, '2178456', 'Aida Friskayani M', 1],
                    [9, '2178094', 'Iswandi', 1],
                    [10, '2144678', 'Zahrul Tanjung', 1],
                    [11, '2176543', 'Abdul Hasyim', 1],
                    [12, '2156789', 'Mesra Siregar', 1],
                    [13, '2134521', 'Kusnadi', 1],
                    [14, '2143576', 'Binnangsih', 1],
                    [15, '2134567', 'Rusman', 1],
                    [16, '2123476', 'Argentina Veda', 1],
                    [17, '2178987', 'Sutarni', 1],
                    [18, '2167324', 'Purwati', 1],
                    [19, '2021287', 'Salimawardi', 1],
                    [20, '2143653', 'Nelmiwati', 0],
                    [21, '2187567', 'Lasmianto', 0],
                    [22, '2187980', 'N.Simanjuntak', 0],
                    [23, '2154987', 'Dandi Irawan', 0],
                    [24, '2176490', 'Zul Asril', 0],
                ];

                // Tampilkan data dalam tabel
                foreach ($data_karyawan as $karyawan) {
                    echo '<tr>';
                    echo '<td>' . $karyawan[0] . '</td>'; // No
                    echo '<td>' . $karyawan[1] . '</td>'; // NIP
                    echo '<td>' . $karyawan[2] . '</td>'; // Nama Karyawan
                    echo '<td>' . $karyawan[3] . '</td>'; // Nilai Akhir
                    echo '</tr>';
                }
                ?>
            </tbody>
        </table>

        <!-- Tombol Print -->
        <div class="text-center mt-4">
            <button class="btn btn-primary" onclick="window.print()">Print Halaman</button>
        </div>
    </div>

    <!-- Link ke Bootstrap JS dan jQuery (opsional) -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>