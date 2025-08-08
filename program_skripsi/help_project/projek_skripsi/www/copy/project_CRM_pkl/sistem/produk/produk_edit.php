    <!-- Bootstrap -->
    <link href="../../vendors/bootstrap/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="../../vendors/font-awesome/css/font-awesome.min.css" rel="stylesheet">
    <!-- NProgress -->
    <link href="../../vendors/nprogress/nprogress.css" rel="stylesheet">
    <!-- bootstrap-daterangepicker -->
    <link href="../../vendors/bootstrap-daterangepicker/daterangepicker.css" rel="stylesheet">
    <!-- iCheck -->
    <link href="../../vendors/iCheck/skins/flat/green.css" rel="stylesheet">
    <!-- Custom Theme Style -->
    <link href="../../build/css/custom.min.css" rel="stylesheet">
  </head>

  <body class="nav-md">
    <div class="container body">
      <div class="main_container">
      <?php 
		include_once "../tools/sidebar.php";
		include_once "../tools/topbar.php";
		$level 	= $_SESSION['sport_level'];
		if ($level == '5'){
			$read = "readonly";
			$read2 = "disabled";
		}else{
			$read = "";
			$read2 = "";
		}
		
		$sql 	= "SELECT * FROM produk WHERE id_produk = '".$_GET['id']."'";
		$query	= mysqli_query($server, $sql);
        $data	= mysqli_fetch_array($query);
		
		$nama	= $data['nama_produk'];
		$des	= $data['deskripsi'];
		$brand  = $data['brand'];
		$stok   = $data['stok'];
		$ket	=$data['id_kategori'];
		$harga	= format_rupiah($data['harga']);
	  ?>
        <!-- page content -->
        <div class="right_col" role="main">
          <div class="">
            
            <div class="page-title">
              <div class="title_left">
                <h3>Produk</h3>
              </div>
            </div>
            <div class="clearfix"></div>

            <div class="row">
              <div class="col-md-12 col-sm-12 col-xs-12">
                <div class="x_panel">
                  <div class="x_title">
                    <h2>Edit Data Produk</h2>
                    <div class="clearfix"></div>
                  </div>
                  <div class="x_content">
                  <?php
if(isset($_POST["btnsimpan"])){
    $id     = $_GET['id']; 
    $nama   = htmlspecialchars(ucwords(strtolower($_POST['inputNama'])));
    $des    = $_POST['inputDes'];
    $brand  = $_POST['brand'];
    $stok   = $_POST['inputStok'];
    $ket    = $_POST['inputKategori'];
    $harga  = htmlspecialchars($_POST['inputHarga']);
    $harga  = str_replace(" ","",$harga);
    $harga  = str_replace(".","",$harga);
    $harga  = str_replace(",","",$harga);
    $namafoto = str_replace(" ","_",$nama);

    $cekuname = mysqli_num_rows(mysqli_query($server, "SELECT nama_produk FROM produk WHERE nama_produk='$nama' AND id_produk != '$id'"));
    
    if ($cekuname > 0){
        echo "<div class='alert alert-warning'>Produk sudah ada</div>";
    } else {
        $nama_file = "";

        // Jika ada file foto baru yang diunggah
        if (!empty($_FILES['inputFoto']['tmp_name'])) {
            $nama_file      = $_FILES['inputFoto']['name'];
            $ekstensi_file  = pathinfo($nama_file, PATHINFO_EXTENSION);
            $nama_file      = $namafoto . "." . $ekstensi_file;
            copy($_FILES['inputFoto']['tmp_name'], "../../images/produk/".$nama_file);
            
            // Update dengan nama file baru
            $addsql = "UPDATE produk SET 
                            nama_produk = '".strip_tags(addslashes($nama))."',
                            deskripsi   = '".strip_tags(addslashes($des))."',
                            brand       = '".strip_tags(addslashes($brand))."',
                            stok        = '$stok',
                            harga       = '$harga',
                            id_kategori = '$ket',
                            foto_produk = '$nama_file'
                        WHERE id_produk = '$id'";
        } else {
            // Update tanpa mengubah foto_produk
            $addsql = "UPDATE produk SET 
                            nama_produk = '".strip_tags(addslashes($nama))."',
                            deskripsi   = '".strip_tags(addslashes($des))."',
                            brand       = '".strip_tags(addslashes($brand))."',
                            stok        = '$stok',
                            harga       = '$harga',
                            id_kategori = '$ket'
                        WHERE id_produk = '$id'";
        }

        $sukses = mysqli_query($server, $addsql);
        
        if ($sukses) {
            echo "<div class='alert alert-success'>Berhasil Memperbaharui Data Produk</div>";
            echo "<meta http-equiv='refresh' content='0;url=?page=produk'>";
        }
    }
}
?>


				  <!-- start of Data Personal -->
                <form name="forminput" method="post" enctype="multipart/form-data" class="form-horizontal form-label-left">
                  <div class="col-md-12 col-sm-12 col-xs-12">
                      <p>&nbsp;</p>
                      <div class="form-group">
                          <label class="control-label col-md-3 col-sm-3 col-xs-12" for="inputNama">Nama Produk</label>
                          <div class="col-md-6 col-sm-6 col-xs-12">
                              <input name="inputNama" type="text" <?php echo $read ?> class="form-control col-md-7 col-xs-12" id="inputNama" placeholder="Nama" title="Nama" value="<?php echo $nama ?>" size="150">
                          </div>
                      </div>
                      <div class="form-group">
                          <label class="control-label col-md-3 col-sm-3 col-xs-12" for="inputKategori">Kategori</label>
                          <div class="col-md-6 col-sm-6 col-xs-12">
                              <select class="form-control col-md-7 col-xs-12" <?php echo $read2 ?> name="inputKategori" required id="inputKategori" title="Kategori">
                                  <option value="">Pilih Kategori</option>
                                  <?php
// Kategori Olahraga
                                $sqlktg = "SELECT * FROM kategori_olahraga ORDER BY kategori_olahraga ASC";
                                $qryktg = mysqli_query($server, $sqlktg);
                                while ($ktg = mysqli_fetch_array($qryktg)) {
                                    $selkat = ($ktg['id_kategori_olahraga'] == $ket) ? "selected" : "";
                                    echo "<option value='" . $ktg['id_kategori_olahraga'] . "' $selkat>" . $ktg['kategori_olahraga'] . "</option>";
                                }

                                // Kategori Musik
                                $sqlktg2 = "SELECT * FROM kategori_musik ORDER BY kategori_musik ASC";
                                $qryktg2 = mysqli_query($server, $sqlktg2);
                                while ($ktg2 = mysqli_fetch_array($qryktg2)) {
                                    $selkat2 = ($ktg2['id_kategori_musik'] == $ket) ? "selected" : "";
                                    echo "<option value='" . $ktg2['id_kategori_musik'] . "' $selkat2>" . $ktg2['kategori_musik'] . "</option>";
                                }
                                ?>
                              </select>
                          </div>
                      </div>
                      <div class="form-group">
                          <label class="control-label col-md-3 col-sm-3 col-xs-12" for="inputDes">Deskripsi</label>
                          <div class="col-md-6 col-sm-6 col-xs-12">
                              <textarea name="inputDes" <?php echo $read ?> class="form-control col-md-7 col-xs-12" id="inputDes" placeholder="Deskripsi" title="Deskripsi" rows="5"><?php echo $des ?></textarea>
                          </div>
                      </div>
                      <div class="form-group">
                          <label class="control-label col-md-3 col-sm-3 col-xs-12" for="brand">Merk/Brand</label>
                          <div class="col-md-6 col-sm-6 col-xs-12">
                              <input name="brand" type="text" <?php echo $read ?> class="form-control col-md-7 col-xs-12" id="brand" placeholder="Merk/Brand" title="Merk/Brand" value="<?php echo $brand ?>" size="5">
                          </div>
                      </div>
                      <div class="form-group">
                          <label class="control-label col-md-3 col-sm-3 col-xs-12" for="inputStok">Stok</label>
                          <div class="col-md-6 col-sm-6 col-xs-12">
                              <input name="inputStok" type="text" class="form-control col-md-7 col-xs-12" id="inputStok" placeholder="Stok" title="Stok" value="<?php echo $stok ?>" size="10">
                          </div>
                      </div>
                      <div class="form-group">
                          <label class="control-label col-md-3 col-sm-3 col-xs-12" for="inputHarga">Harga (Rp.)</label>
                          <div class="col-md-6 col-sm-6 col-xs-12">
                              <input name="inputHarga" type="text" <?php echo $read ?> class="form-control col-md-7 col-xs-12" id="inputHarga" placeholder="Harga" title="Harga" value="<?php echo $harga ?>" size="10">
                          </div>
                      </div>

                      <div class="form-group">
                          <label class="control-label col-md-3 col-sm-3 col-xs-12" for="inputFoto">Foto Produk</label>
                          <div class="col-md-6 col-sm-6 col-xs-12">
                              <input name="inputFoto" type="file" id="inputFoto" class="form-control" />
                              <p class="help-block">Kosongkan jika tidak ingin mengganti foto produk</p>
                          </div>
                      </div>

                          <div class="form-group">
                              <div class="col-md-6 col-sm-6 col-xs-12 col-md-offset-3">
                                  <button type="submit" name="btnsimpan" class="btn btn-success">Simpan</button>
                              </div>
                          </div>
                      </div>
                </form>

                    </div>
                  </div>
                </div>
              </div>
            </div>
            
          </div>
        </div>
        <!-- /page content -->

        <!-- footer content -->
        <?php include "../../lib/footer.php";?>
        <!-- /footer content -->
      </div>
    </div>

    <!-- jQuery -->
    <script src="../../vendors/jquery/dist/jquery.min.js"></script>
    <!-- Bootstrap -->
    <script src="../../vendors/bootstrap/dist/js/bootstrap.min.js"></script>
    <!-- FastClick -->
    <script src="../../vendors/fastclick/lib/fastclick.js"></script>
    <!-- NProgress -->
    <script src="../../vendors/nprogress/nprogress.js"></script>
    <!-- iCheck -->
    <script src="../../vendors/iCheck/icheck.min.js"></script>
    <!-- morris.js -->
    <script src="../../vendors/raphael/raphael.min.js"></script>
    <script src="../../vendors/morris.js/morris.min.js"></script>
    <!-- bootstrap-progressbar -->
    <script src="../../vendors/bootstrap-progressbar/bootstrap-progressbar.min.js"></script>
    <!-- bootstrap-daterangepicker -->
    <script src="../../vendors/moment/min/moment.min.js"></script>
    <script src="../../vendors/bootstrap-daterangepicker/daterangepicker.js"></script>
    <!-- jquery.inputmask -->
    <script src="../../vendors/jquery.inputmask/dist/min/jquery.inputmask.bundle.min.js"></script>
    
    <!-- Custom Theme Scripts -->
    <script src="../../build/js/custom.min.js"></script>

  </body>
</html>