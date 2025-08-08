-- SQL script to create necessary tables for the SAW application

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    attribute1 FLOAT NOT NULL,
    attribute2 FLOAT NOT NULL
    -- Add additional attributes as needed
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NOT NULL
    -- Add additional fields as needed
);
