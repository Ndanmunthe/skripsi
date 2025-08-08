<?php
include_once "../../lib/koneksi.php"; // Pastikan path benar
$sql 	= "SELECT * FROM id_user WHERE login = '".$_SESSION['sport_id']."'";
$query 	= mysqli_query($server, $sql);
$d 		= mysqli_fetch_array($query);
$id_member = $d['id_user'];

$id_pelanggan = $_SESSION['sport_id']; // ID pelanggan dari session
$receiver_id = $_GET["receiver_id"]; // ID management yang diterima

// Jika ada form yang dikirimkan
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Ambil data dari form
    $message_text = mysqli_real_escape_string($server, $_POST['message_text']);
    $sent_at = date('Y-m-d H:i:s');
    
    // Masukkan pesan ke database
    $sql_insert = "INSERT INTO messages (sender_id, receiver_id, message_text, sent_at, is_read) 
                   VALUES ('$id_pelanggan', '$receiver_id', '$message_text', '$sent_at', 0)";
    
    if (!mysqli_query($server, $sql_insert)) {
    echo "Gagal mengirim pesan: " . mysqli_error($server);
}
}
?>
<div class="chat-container">
<div class="chat-header">
    <span class="chat-title">Chat dengan Toko</span>
</div>
    <div class="chat-body" id="chatBody">
    <?php
$id_pelanggan = $_SESSION['sport_id']; // ID pelanggan dari session
$receiver_id = $_GET["receiver_id"]; // ID management yang diterima

$sql_pesan = "SELECT * FROM messages 
              WHERE (sender_id = '$id_pelanggan' AND receiver_id = '$receiver_id') 
              OR (sender_id = '$receiver_id' AND receiver_id = '$id_pelanggan') 
              ORDER BY sent_at ASC";
$query_pesan = mysqli_query($server, $sql_pesan);

while ($data_pesan = mysqli_fetch_assoc($query_pesan)) {
    $isSender = $data_pesan['sender_id'] == $id_pelanggan;
    $bubbleClass = $isSender ? 'sender' : 'receiver';
    $message = htmlspecialchars($data_pesan['message_text']);
    echo "<div class='chat-message $bubbleClass'>
            <div class='message-bubble $bubbleClass'>$message</div>
          </div>";
}

$sql_update = "UPDATE messages SET is_read = 1 
               WHERE receiver_id = '$id_pelanggan' AND sender_id = '$receiver_id'";
mysqli_query($server, $sql_update);

?>


    </div>
    <div class="chat-footer">
    <form id="chatForm" method="POST" style="display: flex; width: 100%;">
            <input type="hidden" name="sender_id" value="<?= $id_pelanggan; ?>">
            <input type="hidden" name="receiver_id" value="<?= $receiver_id; ?>">
            <input type="text" id="messageInput" name="message_text" placeholder="Tulis pesan..." required>
            <button type="submit" id="sendButton">Kirim</button>
        </form>
</div>

</div>

<script>
    const chatBody = document.getElementById('chatBody');
    chatBody.scrollTop = chatBody.scrollHeight; // Scroll otomatis ke bawah
</script>
