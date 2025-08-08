-- SQL script to insert dummy data into products and customers tables

INSERT INTO products (name, price, attribute1, attribute2) VALUES
('Product A', 100, 5, 10),
('Product B', 150, 7, 12),
('Product C', 200, 6, 15);

INSERT INTO customers (name, email, phone) VALUES
('Customer 1', 'customer1@example.com', '1234567890'),
('Customer 2', 'customer2@example.com', '0987654321'),
('Customer 3', 'customer3@example.com', '1122334455');
