-- 1. Tạo bảng Linh kiện (p)
CREATE TABLE p (
    "p#" VARCHAR(10) PRIMARY KEY,
    pname VARCHAR(50),
    color VARCHAR(20),
    weight INT,
    city VARCHAR(50)
);

-- 2. Tạo bảng Vận chuyển (spj)
CREATE TABLE spj (
    "s#" VARCHAR(10),
    "p#" VARCHAR(10),
    "j#" VARCHAR(10),
    qty INT,
    PRIMARY KEY ("s#", "p#", "j#"),
    FOREIGN KEY ("p#") REFERENCES p("p#")
);

-- 3. Thêm dữ liệu mẫu vào bảng p
INSERT INTO p ("p#", pname, color, weight, city) VALUES
('P1', 'Nut', 'Red', 12, 'London'),
('P2', 'Bolt', 'Green', 17, 'Paris'),
('P3', 'Screw', 'Blue', 17, 'Oslo');

-- 4. Thêm dữ liệu mẫu vào bảng spj
INSERT INTO spj ("s#", "p#", "j#", qty) VALUES
('S1', 'P1', 'J1', 200),
('S1', 'P2', 'J1', 400),
('S1', 'P3', 'J2', 300),
('S2', 'P1', 'J1', 100),
('S2', 'P2', 'J2', 200),
('S3', 'P2', 'J1', 150),
('S3', 'P3', 'J3', 250);

-- 5. Chạy truy vấn (Cách 1: GROUP BY)
SELECT "s#"
FROM spj
GROUP BY "s#"
HAVING COUNT(DISTINCT "p#") = (SELECT COUNT(DISTINCT "p#") FROM p);

-- Hoặc chạy truy vấn (Cách 2: NOT EXISTS)
SELECT DISTINCT x."s#"
FROM spj x
WHERE NOT EXISTS (
    SELECT 1
    FROM p
    WHERE NOT EXISTS (
        SELECT 1
        FROM spj y
        WHERE y."s#" = x."s#"
          AND y."p#" = p."p#"
    )
);