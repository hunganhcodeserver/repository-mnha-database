CREATE DATABASE IF NOT EXISTS test_sales;
USE test_sales;

-- Bảng Product
CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    price DECIMAL(10, 2) NOT NULL
);

-- Bảng Sales
CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    product_id INT NOT NULL,
    user_id INT NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

-- Thêm dữ liệu bảng Product
INSERT INTO Product (product_id, price)
VALUES
(1, 10),
(2, 25),
(3, 15);

-- Thêm dữ liệu bảng Sales
INSERT INTO Sales (sale_id, product_id, user_id, quantity)
VALUES
(1, 1, 101, 10),
(2, 2, 101, 1),
(3, 3, 102, 3),
(4, 3, 102, 2),
(5, 2, 103, 3);

-- Kiểm tra dữ liệu
SELECT * FROM Sales;
SELECT * FROM Product;