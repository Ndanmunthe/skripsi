<?php
include 'db.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $name = $_POST['name'];
    $price = $_POST['price'];
    $attribute1 = $_POST['attribute1'];
    $attribute2 = $_POST['attribute2'];

    $sql = "INSERT INTO products (name, price, attribute1, attribute2) VALUES ('$name', '$price', '$attribute1', '$attribute2')";

    if ($conn->query($sql) === TRUE) {
        echo "New product added successfully";
    } else {
        echo "Error: " . $sql . "<br>" . $conn->error;
    }

    $conn->close();
}
?>
<a href="product_management.php">Back to Product Management</a>
