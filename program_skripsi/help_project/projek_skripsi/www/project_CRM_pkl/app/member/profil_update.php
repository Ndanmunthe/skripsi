<div class="span9">
  <ul class="breadcrumb">
    <li><a href="?page=home">Home</a> <span class="divider">/</span></li>
    <li><a href="?page=profil">Profil</a> <span class="divider">/</span></li>
    <li class="active">Update Profil</li>
  </ul>
  <h3> PROFIL UPDATE</h3>
  <hr class="soft"/>
  <?php
  $a = mysqli_query($server, "SELECT * FROM member WHERE id_member='" . $_SESSION['sport_id'] . "'");
  $b = mysqli_fetch_array($a);
  
  $id      = $b['id_member'];
  $telp    = $b['no_telp'];
  $alamat  = $b['alamat'];
  $kota    = $b['kota'];
  $pos     = $b['pos'];
  $member  = $b['member'];
  $email   = $b['email'];
  $fotoLama = $b['foto_member']; // Simpan nama foto lama

  if (isset($_POST['btnupdate'])){
      $telp    = htmlspecialchars($_POST['inputtelp']);
      $alamat  = htmlspecialchars($_POST['inputalamat']);
      $kota    = htmlspecialchars($_POST['inputkota']);
      $pos     = htmlspecialchars($_POST['inputpos']);
      $member  = htmlspecialchars($_POST['inputmember']);
      $email   = htmlspecialchars($_POST['inputemail']);
      
      // Jika ada foto baru diunggah
      if (!empty($_FILES['inputfoto']['tmp_name'])) {
          $nama_file      = $_FILES['inputfoto']['name'];
          $ekstensi_file  = substr(strtolower(strrchr($nama_file, ".")), 1);
          $nama_file      = $id . "." . $ekstensi_file;
          
          // Salin file baru ke direktori
          copy($_FILES['inputfoto']['tmp_name'], "foto_member/" . $nama_file);
      } else {
          // Gunakan foto lama jika tidak ada unggahan baru
          $nama_file = $fotoLama;
      }
      
      // Perbarui data profil
      $addsql = "UPDATE member SET
                    no_telp = '" . strip_tags(addslashes($telp)) . "',
                    alamat = '" . strip_tags(addslashes($alamat)) . "',
                    kota = '" . strip_tags(addslashes($kota)) . "', 
                    pos = '" . strip_tags(addslashes($pos)) . "',
                    member = '" . strip_tags(addslashes($member)) . "',
                    email = '" . strip_tags(addslashes($email)) . "',
                    foto_member = '$nama_file' 
                 WHERE id_member = '" . $_SESSION['sport_id'] . "'";
      $sukses = mysqli_query($server, $addsql);
      
      if ($sukses){
          echo "<div class='alert alert-success alert-dismissible' role='alert'>
                <button type='button' class='close' data-dismiss='alert' aria-label='Close'><span aria-hidden='true'>&times;</span></button>
                <strong>Berhasil Memperbaharui Profil</strong>.
                </div>";
          echo "<meta http-equiv=Refresh content=0;url=?page=profil>";
      }
  }
?>

  <div class="row">
   <form role="form" name="forminput" method="post" enctype="multipart/form-data">
      <div class="span8">
      <div class="well">
        <h5 class="offset1">DATA PERSONAL</h5>
        
        <div class="control-group offset1">
            <label class="control-label" for="inputmember">Nama Lengkap</label>
            <div class="controls">
              <input name="inputmember"  type="text" autofocus required class="span3" id="inputmember" placeholder="Nama Lengkap" title="Nama Lengkap" value="<?php echo $member;?>" maxlength="50">
            </div>
          </div>
          <div class="control-group offset1">
            <label class="control-label" for="inputtelp">No. Telp</label>
            <div class="controls">
              <input name="inputtelp"  type="text" autofocus required class="span3" id="inputtelp" placeholder="No. Telp" title="No. Telp" value="<?php echo $telp;?>" maxlength="15">
            </div>
          </div>
          <div class="control-group offset1">
            <label class="control-label" for="inputalamat">Alamat</label>
            <div class="controls">
              <textarea name="inputalamat" rows="4" autofocus required class="span3" id="inputalamat" placeholder="Alamat" title="Alamat"><?php echo $alamat;?></textarea>
            </div>
          </div>
          <div class="control-group offset1">
            <label class="control-label" for="inputkota">Kota / Kabupaten</label>
            <div class="controls">
              <input name="inputkota"  type="text" autofocus class="span3" id="inputkota" placeholder="Kota / Kabupaten" title="Kota / Kabupaten" autocomplete="on" value="<?php echo $kota;?>" maxlength="50">
            </div>
          </div>
          <div class="control-group offset1">
            <label class="control-label" for="inputpos">Kode Pos</label>
            <div class="controls">
              <input  type="text" autofocus required class="span3" id="inputpos" placeholder="Kode Pos" title="Kode Pos" value="<?php echo $pos;?>" maxlength="6" name="inputpos">
            </div>
          </div>
          
          
          <div class="control-group offset1">
            <label class="control-label" for="inputemail">Email</label>
            <div class="controls">
              <input  name="inputemail" type="email" autofocus required class="span3" id="inputemail" placeholder="Email" title="Email" autocomplete="off" value="<?php echo $email;?>" maxlength="32">
            </div>
          </div>
          <div class="control-group offset1">
            <label class="control-label" for="inputfoto">Foto</label>
            <div class="controls">
              <input  name="inputfoto" type="file" class="span3" id="inputfoto" placeholder="Foto" title="Foto">
            </div>
          </div>
          <br>
          <div class="control-group offset1">
            <div class="controls">
              <button type="submit" name="btnupdate" class="btn btn-md btn-success">Simpan</button>
            </div>
          </div>
        </div>
      </div>
    </form>
    
  </div>
</div>
