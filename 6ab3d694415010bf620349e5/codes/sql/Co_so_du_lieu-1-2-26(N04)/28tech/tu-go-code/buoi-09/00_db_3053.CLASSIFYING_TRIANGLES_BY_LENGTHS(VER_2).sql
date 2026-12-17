-- 1. Xóa bảng cũ nếu đã tồn tại
DROP TABLE IF EXISTS Triangles;

-- 2. Tạo bảng Triangles
CREATE TABLE Triangles (
    A INT,
    B INT,
    C INT
);

-- 3. Thêm dữ liệu
INSERT INTO Triangles (A, B, C)
VALUES
(20, 20, 23),
(20, 20, 20),
(20, 21, 22),
(13, 14, 30);

-- 4. Kiểm tra dữ liệu
SELECT *
FROM Triangles;