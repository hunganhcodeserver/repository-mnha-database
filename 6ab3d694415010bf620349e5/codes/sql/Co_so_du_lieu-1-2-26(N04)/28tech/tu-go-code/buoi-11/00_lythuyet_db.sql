CREATE TABLE departments (
   id INT PRIMARY KEY AUTO_INCREMENT,
   department_name VARCHAR(100) NOT NULL
);
CREATE TABLE employees (
   id INT PRIMARY KEY AUTO_INCREMENT,
   name VARCHAR(100) NOT NULL,
   salary DECIMAL(10,2) NOT NULL,
   department_id INT,
   FOREIGN KEY (department_id) REFERENCES departments(id)
);
INSERT INTO departments (department_name) VALUES
('Nhân sự'),
('Công nghệ thông tin'),
('Tài chính'),
('Marketing');
INSERT INTO employees (name, salary, department_id) VALUES
('Nguyễn Văn An', 12000000, 1),  -- Nhân sự
('Trần Thị Bình', 15000000, 2),  -- Công nghệ thông tin
('Lê Quốc Cường', 13000000, 2),  -- Công nghệ thông tin
('Phạm Hồng Đăng', 11000000, 3), -- Tài chính
('Hoàng Văn Nam', 14000000, NULL); -- Không có phòng ban