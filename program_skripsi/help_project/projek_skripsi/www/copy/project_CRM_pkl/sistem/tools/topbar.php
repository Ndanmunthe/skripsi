 <!-- top navigation -->
<div class="top_nav">
  <div class="nav_menu">
    <nav>
      <div class="nav toggle">
        <a id="menu_toggle"><i class="fa fa-bars"></i></a>
      </div>
      <ul class="nav navbar-nav navbar-right">
      <?php if($_SESSION['sport_level'] == '4'){ 
        $sql_pesan_mgmt = "SELECT COUNT(*) as jumlah_pesan_baru FROM messages WHERE receiver_id = '".$_SESSION['sport_id']."' AND is_read = 0";
        $query_pesan_mgmt = mysqli_query($server, $sql_pesan_mgmt);
        $data_pesan_mgmt = mysqli_fetch_assoc($query_pesan_mgmt);
        $jumlah_pesan_baru_mgmt = $data_pesan_mgmt['jumlah_pesan_baru'];
        ?>
      <li>
  <a href="?page=crm" class="btn btn-primary btn-sm" style="margin: 0px;">
    <i class="fa fa-comments"></i> CRM Center
    <?php if ($jumlah_pesan_baru_mgmt > 0) { ?>
      <span class="badge"><?php echo $jumlah_pesan_baru_mgmt; ?></span>
    <?php } ?>
  </a>
</li>
<?php }else{} ?>
        <li class="">
          <a href="javascript:;" class="user-profile dropdown-toggle" data-toggle="dropdown" aria-expanded="false">
            <img src="images/img.jpg" alt=""><?php echo ucfirst($_SESSION['sport_username'])?>
            <span class=" fa fa-angle-down"></span>
          </a>
          <ul class="dropdown-menu dropdown-usermenu pull-right">
            <li><a href="?page=profil"> Profile</a></li>
            <li><a href="?page=password"><span>Ganti Password</span></a></li>
            <li><a href="?page=logout"><i class="fa fa-sign-out pull-right"></i> Log Out</a></li>
          </ul>
        </li>
			<?php include_once "topbar_alert.php";?>
      </ul>
    </nav>
  </div>
</div>
<!-- /top navigation -->