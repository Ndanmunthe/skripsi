<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Management</title>
    <link rel="stylesheet" href="style.css">
    <script>
        function validateForm() {
            const name = document.getElementById('name').value;
            const price = document.getElementById('price').value;
            const attribute1 = document.getElementById('attribute1').value;
            const attribute2 = document.getElementById('attribute2').value;

            if (!name || !price || !attribute1 || !attribute2) {
                document.getElementById('formFeedback').innerText = "All fields are required.";
                return false;
            }
            document.getElementById('formFeedback').innerText = "";
            return true;
        }
    </script>
</head>
<body>
    <h1>Product Management</h1>
    <form action="add_product.php" method="POST" onsubmit="return validateForm()">
        <label for="name">Product Name:</label>
        <input type="text" id="name" name="name" required>
        
        <label for="price">Price:</label>
        <input type="number" id="price" name="price" required>
        
        <label for="attribute1">Attribute 1:</label>
        <input type="number" id="attribute1" name="attribute1" required>
        
        <label for="attribute2">Attribute 2:</label>
        <input type="number" id="attribute2" name="attribute2" required>
        
        <button type="submit">Add Product</button>
        <div id="formFeedback" style="color: red;"></div>
    </form>
    
    <h2>Existing Products</h2>
    <div id="feedback"></div>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Price</th>
            <th>Attribute 1</th>
            <th>Attribute 2</th>
            <th>Actions</th>
        </tr>
        <!-- Existing products will be populated here from the database -->
    </table>
</body>
</html>
