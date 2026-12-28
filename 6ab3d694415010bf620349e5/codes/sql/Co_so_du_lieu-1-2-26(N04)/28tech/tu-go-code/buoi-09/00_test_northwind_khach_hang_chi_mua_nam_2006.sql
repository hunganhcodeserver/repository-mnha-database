-- =========================================================
-- FILE: TestCustomerDB.sql
-- Muc dich: Tao database mau va thu nghiem cac truy van
-- Yeu cau: MySQL 8.0.31 tro len (ho tro EXCEPT)
-- =========================================================

-- 1. Tao database moi
DROP DATABASE IF EXISTS TestCustomerDB;
CREATE DATABASE TestCustomerDB
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE TestCustomerDB;

-- 2. Tao bang Customer
CREATE TABLE Customer (
    custId      VARCHAR(10) PRIMARY KEY,
    companyName VARCHAR(100) NOT NULL
);

-- 3. Tao bang SalesOrder
CREATE TABLE SalesOrder (
    orderId   INT PRIMARY KEY,
    custId    VARCHAR(10) NOT NULL,
    orderDate DATE NOT NULL,
    CONSTRAINT fk_salesorder_customer
        FOREIGN KEY (custId) REFERENCES Customer(custId)
);

-- 4. Them du lieu vao Customer
INSERT INTO Customer (custId, companyName) VALUES
('C01', 'Company A'),
('C02', 'Company B'),
('C03', 'Company C'),
('C04', 'Company D'),
('C05', 'Company E'),
('C06', 'Company F');

-- 5. Them du lieu vao SalesOrder
INSERT INTO SalesOrder (orderId, custId, orderDate) VALUES
(1, 'C01', '2006-01-15'),
(2, 'C01', '2006-05-20'),
(3, 'C02', '2006-03-10'),
(4, 'C02', '2007-04-15'),
(5, 'C03', '2007-06-20'),
(6, 'C04', '2006-08-12'),
(7, 'C04', '2008-09-10'),
(8, 'C05', '2006-11-25'),
(9, 'C06', '2005-12-20');

-- =========================================================
-- 6. KIEM TRA DU LIEU
-- Chay tung SELECT rieng neu muon xem tung bang.
-- =========================================================

SELECT * FROM Customer ORDER BY custId;

SELECT * FROM SalesOrder ORDER BY orderId;

-- =========================================================
-- 7. CACH 1: IN + EXCEPT
-- Khach hang co don hang, nhung khong co don ngoai nam 2006.
-- =========================================================

SELECT custId, companyName
FROM Customer
WHERE custId IN (
    SELECT custId
    FROM SalesOrder

    EXCEPT

    SELECT custId
    FROM SalesOrder
    WHERE YEAR(orderDate) != 2006
);

-- =========================================================
-- 8. CACH 2: BANG TAM TRONG FROM + EXCEPT
-- =========================================================

SELECT C.custId, C.companyName
FROM Customer AS C,
(
    SELECT custId
    FROM SalesOrder

    EXCEPT

    SELECT custId
    FROM SalesOrder
    WHERE YEAR(orderDate) != 2006
) AS TMP
WHERE C.custId = TMP.custId;

-- =========================================================
-- 9. CACH 3: JOIN + EXCEPT
-- =========================================================

SELECT C.custId, C.companyName
FROM Customer AS C
JOIN SalesOrder AS SO
    ON C.custId = SO.custId

EXCEPT

SELECT C.custId, C.companyName
FROM Customer AS C
JOIN SalesOrder AS SO
    ON C.custId = SO.custId
WHERE YEAR(SO.orderDate) != 2006;

-- =========================================================
-- 10. CACH TUONG DUONG: EXISTS + NOT EXISTS
-- Cach nay dung duoc tren cac phien ban MySQL cu hon.
-- =========================================================

SELECT C.custId, C.companyName
FROM Customer AS C
WHERE EXISTS (
    SELECT 1
    FROM SalesOrder AS SO
    WHERE SO.custId = C.custId
      AND YEAR(SO.orderDate) = 2006
)
AND NOT EXISTS (
    SELECT 1
    FROM SalesOrder AS SO
    WHERE SO.custId = C.custId
      AND YEAR(SO.orderDate) != 2006
);

-- =========================================================
-- 11. KET QUA MONG DOI
-- C01 - Company A
-- C05 - Company E
-- =========================================================
