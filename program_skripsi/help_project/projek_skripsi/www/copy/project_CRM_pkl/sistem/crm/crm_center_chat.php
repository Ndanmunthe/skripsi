    <!-- Bootstrap -->
    <link href="../../vendors/bootstrap/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="../../vendors/font-awesome/css/font-awesome.min.css" rel="stylesheet">
    <!-- NProgress -->
    <link href="../../vendors/nprogress/nprogress.css" rel="stylesheet">
    <!-- bootstrap-daterangepicker -->
    <link href="../../vendors/bootstrap-daterangepicker/daterangepicker.css" rel="stylesheet">
    
    <!-- Custom Theme Style -->
    <link href="../../build/css/custom.min.css" rel="stylesheet">
    <!-- Datatables -->
    <link href="../../vendors/datatables/dataTables.bootstrap.css" rel="stylesheet" type="text/css" />
  </head>

  <body class="nav-md">
    <div class="container body">
      <div class="main_container">
      <?php 
		include_once "../tools/sidebar.php";
		include_once "../tools/topbar.php";
		
	  ?>
        <!-- page content -->
        <div class="right_col" role="main">
          <div class="">
            <div class="clearfix"></div>

            <div class="row">
              <div class="col-md-12 col-sm-12 col-xs-12">
                <div class="x_panel">
                  <div class="x_title">
                    <h2>Daftar Pesan Pelanggan</h2>
                    <div class="clearfix"></div>
                  </div>
                  <div class="x_content">
                    <table id="data-tabel" class="table jambo_table table-striped table-bordered bulk_action">
                      <thead>
                        <tr>
                          <th width="15%">ID Pelanggan</th>
                          <th>Username Pelanggan</th>
                          <th width="20%">#</th>
                        </tr>
                      </thead>
                      <tbody>
                        
                      <?php
                        session_start();
                        error_reporting(E_ALL);
                        ini_set('display_errors', 1);

                        $host   = "localhost";
                        $user   = "root";
                        $pass   = "";
                        $db     = "mahkota_sport";

                        $server = new mysqli($host, $user, $pass, $db);

                        if ($server->connect_error) {
                          die("Gagal koneksi ke server! " . $server->connect_error);
                        }

                        // ID Management
                        $id_management = 'KRY00000002'; // Ganti dengan ID Management yang aktif

                        // ID Pelanggan yang dipilih (jika ada)
                        $id_user = isset($_GET['id_user']) ? $_GET['id_user'] : null;

                        // Ambil daftar pelanggan
                        $sql_customers = "
                          SELECT DISTINCT 
                            l.id_user, l.username
                          FROM login l
                          JOIN messages m ON l.id_user = m.sender_id OR l.id_user = m.receiver_id
                          WHERE l.level = '2'
                        ";
                        $query_customers = $server->query($sql_customers);

                        if ($query_customers->num_rows > 0) {
                          while ($customer = $query_customers->fetch_assoc()) {
                            $selected = $id_user == $customer['id_user'] ? "style='font-weight:bold;'" : "";
                            $sql_pesan_mgmt = "SELECT COUNT(*) as jumlah_pesan_baru FROM messages WHERE sender_id = '".$customer['id_user']."' AND is_read = 0";
                            $query_pesan_mgmt = $server->query($sql_pesan_mgmt);
                            $data_pesan_mgmt = $query_pesan_mgmt->fetch_assoc();
                            $jumlah_pesan_baru_mgmt = $data_pesan_mgmt['jumlah_pesan_baru'];
                      ?>

                      	<tr>
                          <td><?php echo $customer['id_user']?></td>
                          <td><?php echo $customer['username']?></td>
                          <td>
                          <a href="?page=crm_chat&id_user=<?php echo $customer['id_user']?>" title="CRM" class="btn btn-primary btn-sm"><i class="fa fa-comments"></i> Pesan 
                          <?php if ($jumlah_pesan_baru_mgmt > 0) { ?>
                            <span class="badge"><?php echo $jumlah_pesan_baru_mgmt; ?></span>
                          <?php } ?>
                          </a>		
                          </td>
                        </tr>
                        <?php
                        }
                        } else {
                          echo "<p>Belum ada pelanggan.</p>";
                      }
                        ?>
                      </tbody>
                    </table>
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
    <!-- morris.js -->
    <script src="../../vendors/raphael/raphael.min.js"></script>
    <script src="../../vendors/morris.js/morris.min.js"></script>
    <!-- bootstrap-progressbar -->
    <script src="../../vendors/bootstrap-progressbar/bootstrap-progressbar.min.js"></script>
    
    <!-- Custom Theme Scripts -->
    <script src="../../build/js/custom.min.js"></script>
    
    <!-- DATA TABES SCRIPT -->
    <script src="../../vendors/datatables/jquery.dataTables.js" type="text/javascript"></script>
    <script src="../../vendors/datatables/dataTables.bootstrap.js" type="text/javascript"></script>
    <script type="text/javascript">
      $(function () {
        $('#data-tabel').dataTable({
          "bPaginate": true,
          "bLengthChange": true,
          "bFilter": true,
          "bSort": false,
          "bInfo": false,
          "bAutoWidth": true
        });
      });
    </script>

  </body>
</html>