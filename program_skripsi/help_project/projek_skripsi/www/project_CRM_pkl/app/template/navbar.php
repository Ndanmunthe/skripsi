<?php
if(empty($_SESSION['sport_username'])){
?>
<!-- Menu untuk non-member -->
<div id="welcomeLine" class="row"><a href="../sistem/login.php" class="pull-right">Login Admin ?</a></div>
<div id="logoArea" class="navbar">
<a id="smallScreen" data-target="#topMenu" data-toggle="collapse" class="btn btn-navbar">
	<span class="icon-bar"></span>
	<span class="icon-bar"></span>
	<span class="icon-bar"></span>
</a>
  <div class="navbar-inner">
    <a class="brand" href="?page=home"><img src="themes/images/logo.png" width='150' alt="..."/></a>
    <ul id="topMenu" class="nav pull-right">
	  <li class=""><a href="?page=produk&kat=all">Produk</a></li>
	  <li class=""><a href="?page=kontak">Kontak</a></li>
      <li class=""><a href="?page=daftar">Daftar</a></li>
      <li class=""><a href="?page=login">Login</a></li>
	</ul>
  </div>
</div>
<?php } else { 
    $sport_id = isset($_SESSION['sport_id']) ? $_SESSION['sport_id'] : null;
    $sport_username = isset($_SESSION['sport_username']) ? $_SESSION['sport_username'] : 'Guest';

    $SQL_order = $sport_id ? mysqli_query($server, "SELECT id_order FROM orders WHERE id_member ='$sport_id' && status = '1'") : null;
    $DAT_order = $SQL_order ? mysqli_fetch_array($SQL_order) : null;

    $SQL_item  = $DAT_order ? mysqli_query($server, "SELECT * FROM orders_items WHERE id_order='".$DAT_order['id_order']."'") : null;
    $J_item = $SQL_item ? mysqli_num_rows($SQL_item) : 0;

    // Ambil receiver_id dari database CRM
    $sql_receiver = "SELECT id_user FROM login WHERE level = '4' LIMIT 1";
    $query_receiver = mysqli_query($server, $sql_receiver);
    $data_receiver = mysqli_fetch_assoc($query_receiver);
    $receiver_id = isset($data_receiver['id_user']) ? $data_receiver['id_user'] : 0;

    // Pesan jika receiver tidak ditemukan
    $pesan_disabled = $receiver_id === 0 ? "disabled title='Pesan tidak tersedia'" : "";
    $sql_pesan_mgmt = "SELECT COUNT(*) as jumlah_pesan_baru FROM messages WHERE receiver_id = '$sport_id' AND is_read = 0";
    $query_pesan_mgmt = mysqli_query($server, $sql_pesan_mgmt);
    $data_pesan_mgmt = mysqli_fetch_assoc($query_pesan_mgmt);
    $jumlah_pesan_baru_mgmt = $data_pesan_mgmt['jumlah_pesan_baru'];
?>
<!-- Menu untuk member -->
<div id="welcomeLine" class="row-fluid">
  <span class="pull-left">Selamat Datang! <b><a href="?page=profil"><?php echo $sport_username; ?></a></b></span>

  <span class="pull-right">
    <a href="?page=keranjang-belanja" class="btn btn-small btn-primary"><i class="icon icon-shopping-cart"></i> [<?php echo $J_item?>] Item di keranjang belanja anda</a>
    <!-- Tombol Pesan -->
    <a class="btn btn-success" href="?page=pesan&receiver_id=<?php echo $receiver_id; ?>">
                  Pesan <i class="icon-comment"></i>
                  <?php if ($jumlah_pesan_baru_mgmt > 0) { ?>
                    <span class="badge btn-danger"><?php echo $jumlah_pesan_baru_mgmt; ?></span>
                  <?php } ?>
              </a>
  </span>
</div>
<div id="logoArea" class="navbar">
<a id="smallScreen" data-target="#topMenu" data-toggle="collapse" class="btn btn-navbar">
	<span class="icon-bar"></span>
	<span class="icon-bar"></span>
	<span class="icon-bar"></span>
</a>
  <div class="navbar-inner">
    <a class="brand" href="?page=home"><img src="themes/images/logo.png" width='150' alt="..."/></a>
    <ul id="topMenu" class="nav pull-right">
	  <li class=""><a href="?page=profil">Profil</a></li>
	  <li class=""><a href="?page=produk&kat=all">Produk</a></li>
	  <li class=""><a href="?page=konfirmasi">Konfirmasi</a></li>
      <li class=""><a href="?page=kontak">Kontak</a></li>
      <li class=""><a href="?page=cek-pengiriman">Cek Pengiriman</a></li>
      <li class=""><a href="?page=logout">Logout</a></li>
	</ul>
  </div>
</div>
<?php } ?>
