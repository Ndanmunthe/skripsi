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
		
		$nama	= "";
		$des	= "";
		$brand  = "";
		$harga	= "";
		$stok	= "";
		$ket	="";
		$read = ""; // Initialize $read variable
		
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
                    <h2>Tambah Produk Baru</h2>
                    <div class="clearfix"></div>
                  </div>
                  <div class="x_content">
                   <?php
					if(isset($_POST["btnsimpan"])){
						$id_query = mysqli_query($server, "SELECT MAX(id_produk) AS max_id FROM produk");
						$row = mysqli_fetch_assoc($id_query);
						$max_id = $row['max_id'];
						$new_id_number = (int)substr($max_id, 3) + 1; // Increment the numeric part
						$id = "PRD" . str_pad($new_id_number, 8, '0', STR_PAD_LEFT); // Format new ID

						$nama	 = (ucwords(strtolower($_POST['inputNama'])));
						$des	 = $_POST['inputDes'];
						$brand	 = $_POST['inputbrand'];
						$stok	 = $_POST['inputStok'];
						$ket	 = $_POST['inputKategori'];
						$harga	 = $_POST['inputHarga'];
						$harga	 = str_replace(" ","",$harga);
						$harga	 = str_replace(".","",$harga);
						$harga	 = str_replace(",","",$harga);
						$namafoto= str_replace(" ","_",$nama);
						
						$cekuname= mysqli_num_rows(mysqli_query($server, "SELECT nama_produk FROM produk WHERE nama_produk='$nama'"));
						if ($cekuname > 0){
							echo "<div class='alert alert-warning alert-dismissible' role='alert'>
								<button type='button' class='close' data-dismiss='alert' aria-label='Close'><span aria-hidden='true'>&times;</span></button>
								<strong>Produk sudah ada</strong>.
								</div>";
						}else{
							if (!empty($_FILES['inputFoto']['tmp_name'])) {
								$nama_file 		= $_FILES['inputFoto']['name'];
								$ekstensi_file 	= substr(strtolower(strrchr($nama_file, ".")), 1);
								$nama_file 		= $namafoto.".".$ekstensi_file;
								
								copy($_FILES['inputFoto']['tmp_name'],"../../images/produk/".$nama_file);
							}
							else {
								$nama_file = "";
							}
							$addsql = "INSERT INTO produk values ('$id','$nama','$des','$brand','$stok','$harga','$ket','$nama_file')"; 
									
              $sukses = mysqli_query($server, $addsql);
							
							if ($sukses){
								echo "<div class='alert alert-success alert-dismissible' role='alert'>
								<button type='button' class='close' data-dismiss='alert' aria-label='Close'><span aria-hidden='true'>&times;</span></button>
								<strong>Berhasil Menambah Produk</strong>.
								</div>";
								echo "<meta http-equiv=Refresh content=0;url=?page=produk>";
								
							}
						  }	
						}
						?>
				  <!-- start of Data Personal -->
				  <form name="forminput" method="post" enctype="multipart/form-data" class="form-horizontal form-label-left">
                    <div class="col-md-12 col-sm-12 col-xs-12">
                      <p>&nbsp;</p>
                      <div class="form-group">
                        <label class="control-label col-md-3 col-sm-3 col-xs-12" for="inputNama">Nama Produk
                        </label>
                        <div class="col-md-6 col-sm-6 col-xs-12">
                          <input name="inputNama" type="text" required class="form-control col-md-7 col-xs-12" id="inputNama" placeholder="Nama" title="Nama" value="<?php echo $nama?>" size="150">
                        </div>
                      </div>
                      <div class="form-group">
                          <label class="control-label col-md-3 col-sm-3 col-xs-12" for="inputDes">Deskripsi</label>
                          <div class="col-md-6 col-sm-6 col-xs-12">
                          <textarea name="inputDes" <?php echo $read?> class="form-control col-md-7 col-xs-12" id="inputDes" placeholder="Deskripsi" title="Deskripsi" rows="5"><?php echo $des?></textarea>

                          </div>
                      </div>
                      <div class="form-group">
                        <label class="control-label col-md-3 col-sm-3 col-xs-12" for="inputbrand">Merk/Brand
                        </label>
                        <div class="col-md-6 col-sm-6 col-xs-12">
                          <input name="inputbrand" required type="text" class="form-control col-md-7 col-xs-12" id="inputbrand" placeholder="Merk/Brand" title="Merk/Brand" value="<?php echo $brand?>" size="150">
                        </div>
                        </div>
                      <div class="form-group">
                        <label class="control-label col-md-3 col-sm-3 col-xs-12" for="inputStok">Stok</label>
                        <div class="col-md-6 col-sm-6 col-xs-12">
                          <input name="inputStok" type="text" class="form-control col-md-7 col-xs-12" id="inputStok" placeholder="Stok" required title="Stok" value="<?php echo $stok?>" size="10">
                        </div>
                      </div>
                      <div class="form-group">
                        <label class="control-label col-md-3 col-sm-3 col-xs-12" for="inputHarga">Harga (Rp.)
                        </label>
                        <div class="col-md-6 col-sm-6 col-xs-12">
                          <input name="inputHarga" type="text" class="form-control col-md-7 col-xs-12" id="inputHarga" placeholder="Harga" required title="Harga" value="<?php echo $harga?>" size="12">
                        </div>
                      </div>
                      <div class="form-group">
                        <label class="control-label col-md-3 col-sm-3 col-xs-12">Kategori</label>
                        <div class="col-md-6 col-sm-6 col-xs-12">
                        <select class="form-control col-md-7 col-xs-12" name="inputKategori" required title="Kategori">
                            <option value="">Pilih Kategori</option>
                            <?php
                                $sqlktg = "SELECT id_kategori_musik AS id_kategori, kategori_musik AS kategori, 'musik' AS jenis FROM kategori_musik
                                          UNION
                                          SELECT id_kategori_olahraga AS id_kategori, kategori_olahraga AS kategori, 'olahraga' AS jenis FROM kategori_olahraga
                                          ORDER BY kategori ASC";
                                $qryktg = mysqli_query($server, $sqlktg);
                                while ($ktg = mysqli_fetch_array($qryktg)) {
                                    $kt = $ktg['id_kategori'];
                                    $selkat = ($kt == $ket) ? "selected" : "";
                                    echo "<option value=\"$kt\" $selkat>+ {$ktg['kategori']}</option>";
                                }
                            ?>
                        </select>
                        </div>
                      </div>
                      <div class="form-group">
                        <label class="control-label col-md-3 col-sm-3 col-xs-12" for="inputFoto">File Foto</label>
                        <div class="col-md-6 col-sm-6 col-xs-12">
                          <input name="inputFoto" type="file" class="form-control col-md-7 col-xs-12" id="inputFoto" title="File Foto">
                        </div>
                      </div>
                      <div class="ln_solid"></div>
                      
                      <div class="form-group">
                        <div class="col-md-6 col-sm-6 col-xs-12 col-md-offset-3">
                          <a href="?page=produk" class="btn btn-primary">Batal</a>
						  <button class="btn btn-primary" type="reset">Reset</button>
                          <button type="submit" name="btnsimpan" class="btn btn-success">Simpan</button>
                        </div>
                      </div>

                    
                      <!-- end of Data Personal -->
                      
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
