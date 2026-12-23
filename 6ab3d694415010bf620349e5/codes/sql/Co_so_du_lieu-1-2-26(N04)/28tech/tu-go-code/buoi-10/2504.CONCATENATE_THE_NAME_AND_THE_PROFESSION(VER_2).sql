-- 1. Tạo bảng Person
CREATE TABLE Person (
    person_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    profession VARCHAR(50) NOT NULL
);

-- 2. Thêm dữ liệu vào bảng Person
INSERT INTO Person (person_id, name, profession) VALUES
(1, 'Alex', 'Singer'),
(3, 'Alice', 'Actor'),
(2, 'Bob', 'Player'),
(4, 'Messi', 'Doctor'),
(6, 'Tyson', 'Engineer'),
(5, 'Meir', 'Lawyer');