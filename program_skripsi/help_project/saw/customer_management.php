<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Management</title>
    <link rel="stylesheet" href="style.css">
    <script>
        function validateForm() {
            const name = document.getElementById('name').value;
            const email = document.getElementById('email').value;
            const phone = document.getElementById('phone').value;

            if (!name || !email || !phone) {
                document.getElementById('formFeedback').innerText = "All fields are required.";
                return false;
            }
            document.getElementById('formFeedback').innerText = "";
            return true;
        }
    </script>
</head>
<body>
    <h1>Customer Management</h1>
    <form action="add_customer.php" method="POST" onsubmit="return validateForm()">
        <label for="name">Customer Name:</label>
        <input type="text" id="name" name="name" required>
        
        <label for="email">Email:</label>
        <input type="email" id="email" name="email" required>
        
        <label for="phone">Phone:</label>
        <input type="text" id="phone" name="phone" required>
        
        <button type="submit">Add Customer</button>
        <div id="formFeedback" style="color: red;"></div>
    </form>
    
    <h2>Existing Customers</h2>
    <div id="feedback"></div>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Actions</th>
        </tr>
        <!-- Existing customers will be populated here from the database -->
    </table>
</body>
</html>
