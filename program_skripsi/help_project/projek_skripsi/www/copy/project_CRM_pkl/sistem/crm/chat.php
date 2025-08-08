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
    <link rel="stylesheet" type="text/css" href="../js/style.css">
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
                    <h2>Daftar Pesan</h2>
                    <div class="clearfix"></div>
                  </div>
                  <div class="x_content">
                      <tbody>
                        
                      <?php
                      session_start();

                      $host   = "localhost";
                      $user   = "root";
                      $pass   = "";
                      $db     = "mahkota_sport";

                      $server = new mysqli($host, $user, $pass, $db);

                      if ($server->connect_error) {
                          die("Gagal koneksi ke server: " . $server->connect_error);
                      }

                      // ID Management
                      $id_management = 'KRY00000002'; // Ganti dengan ID Management yang aktif

                      // ID Pelanggan yang dipilih (jika ada)
                      $id_user = isset($_GET['id_user']) ? $_GET['id_user'] : null;
                      ?>

                        <div class="chat-container">
                        <div class="chat-header">
                            <span class="chat-title">Chat dengan <?php echo $id_user?></span>
                        </div>
                            <div class="chat-body" id="chatBody">
                            
                            <?php
                            if ($_SERVER['REQUEST_METHOD'] === 'POST') {
                                // Ambil data dari form
                                $message_text = $server->real_escape_string($_POST['message_text']);
                                $sent_at = date('Y-m-d H:i:s');
                                
                                // Masukkan pesan ke database
                                $sql_insert = "INSERT INTO messages (sender_id, receiver_id, message_text, sent_at, is_read) 
                                              VALUES ('$id_management', '$id_user', '$message_text', '$sent_at', 0)";
                                
                                if (!$server->query($sql_insert)) {
                                    echo "Gagal mengirim pesan: " . $server->error;
                                }
                            }
                            // Ambil riwayat chat
                            $sql_chat = "
                                SELECT sender_id, receiver_id, message_text, sent_at
                                FROM messages
                                WHERE (sender_id = '$id_management' OR receiver_id = '$id_management')
                            ";
                            if ($id_user) {
                                $sql_chat .= " AND (sender_id = '$id_user' OR receiver_id = '$id_user')";
                            }
                            $sql_chat .= " ORDER BY sent_at ASC";
                            $query_chat = $server->query($sql_chat);
                                    
                            while ($data_pesan = $query_chat->fetch_assoc()) {
                                $isSender = $data_pesan['sender_id'] == $id_management;
                                $bubbleClass = $isSender ? 'sender' : 'receiver';
                                $message = htmlspecialchars($data_pesan['message_text']);
                                echo "<div class='chat-message $bubbleClass'>
                                        <div class='message-bubble $bubbleClass'>$message</div>
                                      </div>";
                            }
                                    
                            $sql_update = "UPDATE messages SET is_read = 1 
                                          WHERE receiver_id = '$id_management' AND sender_id = '$id_user'";
                            $server->query($sql_update);
                            ?>                     
                            </div>
                            <div class="chat-footer">
                            <form id="chatForm" method="POST" style="display: flex; width: 100%;">
                                    <input type="hidden" name="sender_id" value="<?= $id_management; ?>">
                                    <input type="hidden" name="receiver_id" value="<?= $id_user; ?>">
                                    <input type="text" id="messageInput" name="message_text" placeholder="Tulis pesan..." required>
                                    <button type="submit" id="sendButton">Kirim</button>
                                </form>
                        </div>
                        
                        </div>
                        
                        <script>
                            const chatBody = document.getElementById('chatBody');
                            chatBody.scrollTop = chatBody.scrollHeight; // Scroll otomatis ke bawah
                        </script>                        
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