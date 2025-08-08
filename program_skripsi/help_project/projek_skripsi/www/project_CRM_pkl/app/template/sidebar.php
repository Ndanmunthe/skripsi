<?php
$sql_alat 	= mysqli_query($server, "SELECT id_alat,nama_alat FROM alat ORDER BY nama_alat ASC");
$j_alat	= mysqli_num_rows($sql_alat);

$sql_kategori_musik 	= mysqli_query($server, "SELECT * FROM kategori_musik ORDER BY kategori_musik ASC");
$j_kategori_musik		= mysqli_num_rows($sql_kategori_musik);

$sql_kategori_olahraga 	= mysqli_query($server, "SELECT * FROM kategori_olahraga ORDER BY kategori_olahraga ASC");
$j_kategori_olahraga		= mysqli_num_rows($sql_kategori_olahraga);
?>

<!-- Sidebar -->
<div id="sidebar" class="span3">
    <ul id="sideManu" class="nav nav-tabs nav-stacked">
        <li class="subMenu open"><a> KATEGORI </a>
            <ul>
            <li><a class="active" href="?page=produk&kat=all"><i class="icon-chevron-right"></i>ALL </a></li>
            
                <li><a> ALAT MUSIK [<?php echo $j_kategori_musik?>] </a>
                    <ul>
                        <?php
                            while ($d_kategori = mysqli_fetch_array($sql_kategori_musik)){
                                $nama_kategori_musik = $d_kategori['kategori_musik'];
                                $nama_kategori_musik_tampil = $d_kategori['id_kategori_musik'];
                        ?>
                        <li><a class="active" href="?page=produk&kat=<?php echo $nama_kategori_musik_tampil?>"><i class="icon-chevron-right"></i><?php echo $nama_kategori_musik?></a></li>
                        <?php }?>
                    </ul>
                </li>
                <li><a> ALAT OLAHRAGA [<?php echo $j_kategori_olahraga?>] </a>
                    <ul>
                        <?php
                            while ($d_kategori = mysqli_fetch_array($sql_kategori_olahraga)){
                                $nama_kategori_olahraga = $d_kategori['kategori_olahraga'];
                                $nama_kategori_olahraga_tampil = $d_kategori['id_kategori_olahraga'];
                        ?>
                        <li><a class="active" href="?page=produk&kat=<?php echo $nama_kategori_olahraga_tampil?>"><i class="icon-chevron-right"></i><?php echo $nama_kategori_olahraga?></a></li>
                        <?php }?>
                    </ul>
                </li>
            </ul>
        </li>
        <!--
        <li class="subMenu"><a> JENIS ALAT [<?php echo $j_alat?>] </a>
        <ul style="display:none">
            <?php
				while ($d_alat = mysqli_fetch_array($sql_alat)){
					$nama_alat = $d_alat['nama_alat'];
					$nama_alat_tampil = (str_replace(" ","-",strtolower($nama_alat)));
            ?>
            <li><a class="active" href="?page=produk&kat=null&car=<?php echo $nama_alat_tampil?>"><i class="icon-chevron-right"></i><?php echo $nama_alat?></a></li>
            <?php }?>												
        </ul>
        </li>
        -->
    </ul>
    <br/>
        <div class="thumbnail">
            <img src="themes/images/payment_methods.png" title="Bootshop Payment Methods" alt="Payments Methods">
            <div class="caption">
              <h5>Payment Methods</h5>
            </div>
          </div>
	</div>