<?php
date_default_timezone_set("Asia/Jakarta");
session_start();

$host	="localhost";
$user	="root";
$pass	="";
$db		="mahkota_sport";

$server = mysqli_connect($host,$user,$pass, $db) or die ("Gagal koneksi ke server!");
if(!$server){
	die ("Database tidak ditemukan!");
}
?>
