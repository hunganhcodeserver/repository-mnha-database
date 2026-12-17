-- -- 1. Xóa bảng cũ nếu đã tồn tại
-- DROP TABLE IF EXISTS Employees;

-- -- 2. Tạo bảng Employees
-- CREATE TABLE Employees (
--     employee_id INT PRIMARY KEY,
--     name VARCHAR(100),
--     salary INT
-- );

-- -- 3. Thêm dữ liệu
-- INSERT INTO Employees (employee_id, name, salary)
-- VALUES
-- (2, 'Meir', 3000),
-- (3, 'Michael', 3800),
-- (7, 'Addilyn', 7400),
-- (8, 'Juan', 6100),
-- (9, 'Kannon', 7700);

-- -- 4. Kiểm tra dữ liệu
-- SELECT *
-- FROM Employees;

select employee_id,
    case
        when employee_id % 2 = 1 and name not like 'M%' then salary
        else
    end as bonus
from Employees;
