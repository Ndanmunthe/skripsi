<!DOCTYPE html>
<html lang="en">
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Mahkota Sport</title>
	<?php
    //1 = Administrator
    //3 = Karyawan [Sales]
    //4 = Karyawan [Managemen]
    //5 = Karyawan [Gudang]
    include_once "../../lib/koneksi.php";
	include_once "../../lib/fungsi.php";
    if((empty($_SESSION['sport_username'])) or (empty($_SESSION['sport_password']))) {
		echo "<meta http-equiv='refresh' content='0; url=../../login.php'>";
		exit;
    }else if(!empty($_SESSION['sport_level'])){
		
		// ADMINISTRATOR
        if($_SESSION['sport_level'] == '1'){
        	if ($_GET['page'] == 'karyawan'){ include "../karyawan/karyawan.php";}else
			if ($_GET['page'] == 'tambah-karyawan'){ include "../karyawan/karyawan_tambah.php";}else
			if ($_GET['page'] == 'hapus-karyawan'){ include "../index/hapus.php";}else
			if ($_GET['page'] == 'profil-karyawan'){ include "../karyawan/profil_karyawan.php";}else
			if ($_GET['page'] == 'blokir'){ include "../blokir/blokir.php";}else
			if ($_GET['page'] == 'unblokir'){ include "../blokir/unblokir.php";}else
			if ($_GET['page'] == 'member'){ include "../member/member.php";}else
			if ($_GET['page'] == 'profil-member'){ include "../member/profil_member.php";}else
			if ($_GET['page'] == 'hapus-member'){ include "hapus.php";}else
			if ($_GET['page'] == 'kategori-musik'){ include "../kategori/kategori_musik.php";}else
			if ($_GET['page'] == 'hapus-kategori-musik'){ include "hapus.php";}else
			if ($_GET['page'] == 'kategori-olahraga'){ include "../kategori/kategori_olahraga.php";}else
			if ($_GET['page'] == 'hapus-kategori-olahraga'){ include "hapus.php";}else
			if ($_GET['page'] == 'kendaraan'){ include "../kendaraan/kendaraan.php";}else
			if ($_GET['page'] == 'hapus-kendaraan'){ include "hapus.php";}else
			if ($_GET['page'] == 'update-kendaraan'){ include "../kendaraan/kendaraan_update.php";}else
			if ($_GET['page'] == 'promo'){ include "../promo/promo.php";}else
			if ($_GET['page'] == 'tambah-promo'){ include "../promo/promo_tambah.php";}else
			if ($_GET['page'] == 'hapus-promo'){ include "hapus.php";}else
			if ($_GET['page'] == 'edit-promo'){ include "../promo/promo_edit.php";}else
			if ($_GET['page'] == 'produk'){ include "../produk/produk.php";}else
			if ($_GET['page'] == 'produk-detail'){ include "../produk/produk_detail.php";}else
			if ($_GET['page'] == 'tambah-produk'){ include "../produk/produk_tambah.php";}else
			if ($_GET['page'] == 'edit-produk'){ include "../produk/produk_edit.php";}else
			if ($_GET['page'] == 'hapus-produk'){ include "hapus.php";}else
			
			if ($_GET['page'] == 'order'){ include "../order/order.php";}else
			if ($_GET['page'] == 'detail-transaksi'){ include "../order/order_detail.php";}else
			
			
			{}   
		
        }else
		if($_SESSION['sport_level'] == '3'){
			if ($_GET['page'] == 'member'){ include "../member/member.php";}else
			if ($_GET['page'] == 'profil-member'){ include "../member/profil_member.php";}else
			if ($_GET['page'] == 'hapus-member'){ include "../hapus/hapus.php";}else
			if ($_GET['page'] == 'produk'){ include "../produk/produk.php";}else
			if ($_GET['page'] == 'produk-detail'){ include "../produk/produk_detail.php";}else
			if ($_GET['page'] == 'history-order'){ include "../order/order_history.php";}else
			if ($_GET['page'] == 'order'){ include "../order/order.php";}else
			if ($_GET['page'] == 'detail-transaksi'){ include "../order/order_detail.php";}else
			{}
            
        }else
		if($_SESSION['sport_level'] == '5'){
			if ($_GET['page'] == 'order'){ include "../order/order.php";}else
			if ($_GET['page'] == 'detail-transaksi'){ include "../order/order_detail.php";}else
			if ($_GET['page'] == 'produk'){ include "../produk/produk.php";}else
			if ($_GET['page'] == 'produk-detail'){ include "../produk/produk_detail.php";}else
			if ($_GET['page'] == 'edit-produk'){ include "../produk/produk_edit.php";}else
			if ($_GET['page'] == 'pengiriman'){ include "../order/pengiriman.php";}else
			if ($_GET['page'] == 'surat-jalan'){ include "../surat_jalan/surat_jalan.php";}else
			if ($_GET['page'] == 'cetak-surat-jalan'){ include "../print/print_surat_jalan.php";}else
			{}
            
        }
		else
		if($_SESSION['sport_level'] == '4'){
			if ($_GET['page'] == 'karyawan'){ include "../karyawan/karyawan.php";}else
			if ($_GET['page'] == 'tambah-karyawan'){ include "../karyawan/karyawan_tambah.php";}else
			if ($_GET['page'] == 'hapus-karyawan'){ include "hapus.php";}else
			if ($_GET['page'] == 'profil-karyawan'){ include "../karyawan/profil_karyawan.php";}else
			if ($_GET['page'] == 'blokir'){ include "../blokir/blokir.php";}else
			if ($_GET['page'] == 'unblokir'){ include "../blokir/unblokir.php";}else
			if ($_GET['page'] == 'member'){ include "../member/member.php";}else
			if ($_GET['page'] == 'profil-member'){ include "../member/profil_member.php";}else
			if ($_GET['page'] == 'hapus-member'){ include "hapus.php";}else
			if ($_GET['page'] == 'history-order'){ include "../order/order_history.php";}else
			if ($_GET['page'] == 'order'){ include "../order/order.php";}else
			if ($_GET['page'] == 'detail-transaksi'){ include "../order/order_detail.php";}else
			if ($_GET['page'] == 'produk'){ include "../produk/produk.php";}else
			if ($_GET['page'] == 'produk-detail'){ include "../produk/produk_detail.php";}else
			if ($_GET['page'] == 'tambah-produk'){ include "../produk/produk_tambah.php";}else
			if ($_GET['page'] == 'edit-produk'){ include "../produk/produk_edit.php";}else
			if ($_GET['page'] == 'hapus-produk'){ include "hapus.php";}else
			if ($_GET['page'] == 'pembayaran'){ include "../order/pembayaran.php";}else
			if ($_GET['page'] == 'tools'){ include "../order/order_tools.php";}else
			if ($_GET['page'] == 'surat-jalan'){ include "../surat_jalan/surat_jalan.php";}else
			if ($_GET['page'] == 'cetak-surat-jalan'){ include "../print/print_surat_jalan.php";}else
			if ($_GET['page'] == 'laporan-transaksi'){ include "../transaksi/transaksi.php";}else
			if ($_GET['page'] == 'cetak-transaksi'){ include "../print/print_transaksi.php";}else
			if ($_GET['page'] == 'rekap-faktur'){ include "../rekap/rekap_faktur.php";}else
			if ($_GET['page'] == 'cetak-rekap-faktur'){ include "../print/print_rekap_faktur.php";}else
			if ($_GET['page'] == 'crm') {include "../crm/crm_center_chat.php";} else
			if ($_GET['page'] == 'crm_chat') {include "../crm/chat.php";} else
			{}
            
        }
			
			if ($_GET['page'] == 'home'){ include "index2.php";}else
			if ($_GET['page'] == 'logout'){ include "../../lib/logout.php";}else
            if ($_GET['page'] == 'profil'){ include "../karyawan/profil.php";}
			if ($_GET['page'] == 'profil-update'){ include "../karyawan/profil_update.php";}else
			if ($_GET['page'] == 'password'){ include "../password/password.php";}else
			{}
    }
    
    ?>