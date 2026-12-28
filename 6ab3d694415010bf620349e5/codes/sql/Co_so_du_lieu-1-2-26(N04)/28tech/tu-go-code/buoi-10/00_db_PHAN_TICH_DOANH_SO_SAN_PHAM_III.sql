-- 1. Tạo và chọn database
CREATE DATABASE IF NOT EXISTS SalesDB;
USE SalesDB;

-- 2. Tạo bảng Product trước (do Sales tham chiếu khóa ngoại tới bảng này)
CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50) NOT NULL
);

-- 3. Tạo bảng Sales
CREATE TABLE Sales (
    sale_id INT,
    product_id INT,
    year INT,
    quantity INT,
    price INT,
    PRIMARY KEY (sale_id, year),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

-- 4. Thêm dữ liệu vào bảng Product
INSERT INTO Product (product_id, product_name) VALUES
(100, 'Nokia'),
(200, 'Apple'),
(300, 'Samsung');

-- 5. Thêm dữ liệu vào bảng Sales
INSERT INTO Sales (sale_id, product_id, year, quantity, price) VALUES
(1, 100, 2008, 10, 5000),
(2, 100, 2009, 12, 5000),
(7, 200, 2011, 15, 9000);