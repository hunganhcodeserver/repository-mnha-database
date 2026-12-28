-- Tạo bảng Products
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    store1 INT,
    store2 INT,
    store3 INT
);

-- Thêm dữ liệu
INSERT INTO Products (product_id, store1, store2, store3)
VALUES
(0, 95, 100, 105),
(1, 70, NULL, 80);

-- Kiểm tra dữ liệu
SELECT * FROM Products;