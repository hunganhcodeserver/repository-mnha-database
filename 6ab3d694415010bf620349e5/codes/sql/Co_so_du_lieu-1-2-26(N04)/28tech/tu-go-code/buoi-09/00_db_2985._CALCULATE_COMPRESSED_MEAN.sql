-- 1. Xóa bảng cũ nếu đã tồn tại
DROP TABLE IF EXISTS Orders;

-- 2. Tạo bảng Orders
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    item_count INT,
    order_occurrences INT
);

-- 3. Thêm dữ liệu
INSERT INTO Orders (order_id, item_count, order_occurrences)
VALUES
(10, 1, 500),
(11, 2, 1000),
(12, 3, 800),
(13, 4, 1000);

-- 4. Kiểm tra dữ liệu
SELECT *
FROM Orders;