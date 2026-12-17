CREATE DATABASE IF NOT EXISTS ecommerce_ops;
USE ecommerce_ops;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(30),
    signup_date DATE,
    segment VARCHAR(20)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(30),
    unit_price DECIMAL(10,2),
    cost_price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    ship_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    discount_pct DECIMAL(4,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(101, 'Aarav Sharma', 'Ranchi', '2025-01-10', 'Corporate'),
(102, 'Priya Verma', 'Bengaluru', '2025-01-15', 'Consumer'),
(103, 'Rohan Das', 'Kolkata', '2025-02-02', 'Consumer'),
(104, 'Neha Singh', 'Ranchi', '2025-02-18', 'Home Office'),
(105, 'Vikram Joshi', 'Mumbai', '2025-03-05', 'Corporate'),
(106, 'Ananya Roy', 'Delhi', '2025-03-20', 'Consumer'),
(107, 'Kabir Mehta', 'Pune', '2025-04-11', 'Home Office'),
(108, 'Sneha Gupta', 'Ranchi', '2025-05-01', 'Consumer');

INSERT INTO products VALUES
(1, 'ErgoMesh Office Chair', 'Furniture', 12000.00, 7500.00),
(2, 'Standing Desk Converter', 'Furniture', 18500.00, 12000.00),
(3, 'Noise-Canceling Headset', 'Technology', 6500.00, 3800.00),
(4, '27-Inch 4K Monitor', 'Technology', 24000.00, 17500.00),
(5, 'Wireless Mechanical Keyboard', 'Technology', 4200.00, 2100.00),
(6, 'Executive Leather Planner', 'Office Supplies', 1200.00, 450.00),
(7, 'Heavy-Duty Paper Shredder', 'Office Supplies', 5500.00, 3400.00);

INSERT INTO orders VALUES
(1001, 101, '2025-01-12', '2025-01-14', 'Delivered'),
(1002, 102, '2025-01-18', '2025-01-24', 'Delivered'),
(1003, 101, '2025-02-05', '2025-02-07', 'Delivered'),
(1004, 103, '2025-02-14', NULL, 'Cancelled'),
(1005, 104, '2025-02-22', '2025-02-28', 'Delivered'),
(1006, 105, '2025-03-08', '2025-03-10', 'Delivered'),
(1007, 102, '2025-03-15', '2025-03-22', 'Delivered'),
(1008, 106, '2025-03-25', NULL, 'Processing'),
(1009, 101, '2025-04-02', '2025-04-04', 'Delivered'),
(1010, 107, '2025-04-15', '2025-04-21', 'Delivered'),
(1011, 105, '2025-05-03', '2025-05-05', 'Delivered'),
(1012, 104, '2025-05-10', NULL, 'Cancelled');

INSERT INTO order_items VALUES
(1, 1001, 1, 2, 0.05),
(2, 1001, 5, 2, 0.00),
(3, 1002, 4, 1, 0.10),
(4, 1003, 2, 1, 0.00),
(5, 1003, 3, 3, 0.15),
(6, 1004, 6, 5, 0.00),
(7, 1005, 1, 1, 0.10),
(8, 1005, 6, 4, 0.05),
(9, 1006, 4, 2, 0.05),
(10, 1006, 5, 2, 0.10),
(11, 1007, 3, 1, 0.00),
(12, 1008, 7, 1, 0.05),
(13, 1009, 4, 1, 0.00),
(14, 1010, 2, 1, 0.20),
(15, 1011, 1, 3, 0.10),
(16, 1012, 5, 2, 0.00);
