CREATE TABLE salesperson (
   sales_id INT PRIMARY KEY,
   name VARCHAR(100)
);
CREATE TABLE orders (
   order_id INT PRIMARY KEY,
   sales_id INT,
   region VARCHAR(50),
   FOREIGN KEY (sales_id) REFERENCES salesperson(sales_id)
);
-- Dữ liệu cho bảng salesperson
INSERT INTO salesperson (sales_id, name) VALUES
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie'),
(4, 'Diana');
-- Dữ liệu cho bảng orders
INSERT INTO orders (order_id, sales_id, region) VALUES
(101, 1, 'North'),
(102, 1, 'South'),
(103, 2, 'North'),
(104, 2, 'East'),
(105, 3, 'South');