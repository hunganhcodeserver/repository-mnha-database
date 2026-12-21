-- Dùng IFNULL để thay thế NULL
-- Dùng NULLIF để tránh lỗi chia cho 0 hoặc lọc dữ liệu



SELECT * FROM northwind.customer;

select custID, IFNULL(fax, 'Chua co fax') as note
from Customer