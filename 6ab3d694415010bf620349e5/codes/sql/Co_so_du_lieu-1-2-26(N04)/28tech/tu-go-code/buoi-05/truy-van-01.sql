-- 1. Tạo bảng Linh kiện (p)
CREATE TABLE p (
    p# VARCHAR(10) PRIMARY KEY,
    pname VARCHAR(50),
    color VARCHAR(20),
    weight INT,
    city VARCHAR(50)
);

-- 2. Tạo bảng Vận chuyển (spj)
CREATE TABLE spj (
    s# VARCHAR(10),
    p# VARCHAR(10),
    j# VARCHAR(10),
    qty INT,
    PRIMARY KEY (s#, p#, j#),
    FOREIGN KEY (p#) REFERENCES p(p#)
);

-- 3. Thêm dữ liệu mẫu vào bảng p (có 3 linh kiện: P1, P2, P3)
INSERT INTO p (p#, pname, color, weight, city) VALUES
('P1', 'Nut', 'Red', 12, 'London'),
('P2', 'Bolt', 'Green', 17, 'Paris'),
('P3', 'Screw', 'Blue', 17, 'Oslo');

-- 4. Thêm dữ liệu mẫu vào bảng spj
-- S1 cung cấp đủ cả P1, P2, P3
-- S2 chỉ cung cấp P1, P2
-- S3 chỉ cung cấp P2, P3
INSERT INTO spj (s#, p#, j#, qty) VALUES
('S1', 'P1', 'J1', 200),
('S1', 'P2', 'J1', 400),
('S1', 'P3', 'J2', 300),
('S2', 'P1', 'J1', 100),
('S2', 'P2', 'J2', 200),
('S3', 'P2', 'J1', 150),
('S3', 'P3', 'J3', 250);