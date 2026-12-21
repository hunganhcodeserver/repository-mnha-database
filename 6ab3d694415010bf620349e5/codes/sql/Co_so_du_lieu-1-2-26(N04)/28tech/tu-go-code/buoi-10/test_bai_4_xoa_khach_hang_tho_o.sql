-- Bài 4: Xóa khách hàng chưa từng đặt hàng

-- Tạo bảng sao chép từ Customer
CREATE TABLE test_bai_4_xoa_khach_hang_tho_o
AS
SELECT * FROM Customer;

-- Xem dữ liệu trước khi xóa
SELECT * FROM test_bai_4_xoa_khach_hang_tho_o;

-- Xem khách hàng sẽ bị xóa
SELECT *
FROM test_bai_4_xoa_khach_hang_tho_o
WHERE custId NOT IN (
    SELECT DISTINCT custId FROM SalesOrder
);

-- Xóa khách hàng chưa từng đặt hàng
DELETE FROM test_bai_4_xoa_khach_hang_tho_o
WHERE custId NOT IN (
    SELECT DISTINCT custId FROM SalesOrder
);

-- Xem kết quả sau khi xóa
SELECT * FROM test_bai_4_xoa_khach_hang_tho_o;

-- Kiểm tra bảng gốc
SELECT * FROM Customer;