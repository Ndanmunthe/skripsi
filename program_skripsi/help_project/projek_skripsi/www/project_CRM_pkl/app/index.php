﻿<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <title>Mahkota Sport🎵⚽</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="">
    <meta name="author" content="">

	<!-- Bootstrap style --> 
    <link id="callCss" rel="stylesheet" href="themes/bootshop/bootstrap.min.css" media="screen"/>
    <link href="themes/css/base.css" rel="stylesheet" media="screen"/>
	<!-- Bootstrap style responsive -->	
	<link href="themes/css/bootstrap-responsive.min.css" rel="stylesheet"/>
	<link href="themes/css/font-awesome.css" rel="stylesheet" type="text/css">
	<!-- Google-code-prettify -->	
	<link href="themes/js/google-code-prettify/prettify.css" rel="stylesheet"/>
	<link rel="stylesheet" type="text/css" href="themes/css/style.css">
	<!-- fav and touch icons -->
    <link rel="shortcut icon" href="themes/images/logo.png">
    
  </head>
<body>
<div id="header">
<div class="container">

<!-- Navbar ================================================== -->
<?php
session_start(); // Start the session at the beginning
if (isset($_GET['page']) && $_GET['page'] == 'logout') {
    include "logout.php"; // Handle logout before any output
}
$host	="localhost";
$user	="root";
$pass	="";
$db		="mahkota_sport";

$server = mysqli_connect($host,$user,$pass, $db) or die ("Gagal koneksi ke server!");
include_once "../lib/fungsi.php";
include "template/navbar.php";
?>

</div>
</div>
<!-- Header End====================================================================== -->
<?php
if ($_GET['page'] == 'home'){include "template/slider.php";}else{}
?>
<div id="mainBody">
  <div class="container">
	<div class="row">
	<?php
	// Sidebar ================================================== 
    include "template/sidebar.php";

	// Sidebar end===============================================
	// Content ==================================================
    if ($_GET['page'] == 'kontak'){include "template/kontak.php";}else
	if ($_GET['page'] == 'home'){include "home.php";}else
	if ($_GET['page'] == 'login'){include "member/login.php";}else
	if ($_GET['page'] == 'daftar'){include "member/register.php";}else
	if ($_GET['page'] == 'produk'){include "produk/produk.php";}else
	if ($_GET['page'] == 'produk-detail'){include "produk/produk_detail.php";}else
	{}
    
	if(!empty($_SESSION['sport_username'])){
	 	if ($_GET['page'] == 'logout'){include "logout.php";}else
		if ($_GET['page'] == 'profil'){include "member/profil.php";}else
		if ($_GET['page'] == 'profil-update'){include "member/profil_update.php";}else
		if ($_GET['page'] == 'keranjang-belanja'){include "keranjang/cart.php";}else
		if ($_GET['page'] == 'detail-transaksi'){include "keranjang/cart_order.php";}else
		if ($_GET['page'] == 'pembayaran'){include "keranjang/cart_pembayaran.php";}else
		if ($_GET['page'] == 'tools'){include "keranjang/cart_tools.php";}else
		if ($_GET['page'] == 'konfirmasi'){include "keranjang/cart_konfirmasi.php";}else
		if ($_GET['page'] == 'cek-pengiriman'){include "keranjang/cek_pengiriman.php";}else
		if ($_GET['page'] == 'pesan'){include "crm_pesan/pesan_pelanggan.php";}else
		{}
	}
	 ?>
	</div>
  </div>
</div>
<!-- Footer ================================================================== -->
	<?php include "template/footer.php";?>
<!-- Placed at the end of the document so the pages load faster ============================================= -->
	<script src="themes/js/jquery.js" type="text/javascript"></script>
	<script src="themes/js/bootstrap.min.js" type="text/javascript"></script>
	<script src="themes/js/google-code-prettify/prettify.js"></script>
	<script src="themes/js/bootshop.js"></script>
    <script src="themes/js/jquery.lightbox-0.5.js"></script>
	
</body>
</html>
