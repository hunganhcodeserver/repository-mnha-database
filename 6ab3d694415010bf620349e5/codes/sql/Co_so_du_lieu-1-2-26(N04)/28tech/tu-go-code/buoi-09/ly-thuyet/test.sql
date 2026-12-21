
-- ==========================================
-- 1. TAO DATABASE
-- ==========================================

DROP DATABASE IF EXISTS TestCustomer2028;

CREATE DATABASE TestCustomer2028
CHARACTER SET utf8mb4;

USE TestCustomer2028;

-- ==========================================
-- 2. TAO BANG CUSTOMER
-- ==========================================

CREATE TABLE Customer (
    custId VARCHAR(10) PRIMARY KEY,
    companyName VARCHAR(100)
);

-- ==========================================
-- 3. TAO BANG SALESORDER
-- ==========================================

CREATE TABLE SalesOrder (
    orderId INT PRIMARY KEY,
    custId VARCHAR(10),
    orderDate DATE,
    FOREIGN KEY (custId) REFERENCES Customer(custId)
);

-- ==========================================
-- 4. THEM DU LIEU CUSTOMER
-- ==========================================

INSERT INTO Customer VALUES
('C01', 'Company A'),
('C02', 'Company B'),
('C03', 'Company C'),
('C04', 'Company D'),
('C05', 'Company E'),
('C06', 'Company F');

-- ==========================================
-- 5. THEM DU LIEU SALESORDER
-- ==========================================

INSERT INTO SalesOrder VALUES
(1, 'C01', '2028-01-15'),
(2, 'C01', '2028-05-20'),

(3, 'C02', '2028-03-10'),
(4, 'C02', '2029-04-15'),

(5, 'C03', '2027-06-20'),

(6, 'C04', '2028-08-12'),
(7, 'C04', '2030-09-10'),

(8, 'C05', '2028-11-25'),

(9, 'C06', '2025-12-20');

-- ==========================================
-- 6. KIEM TRA DU LIEU
-- ==========================================

SELECT * FROM Customer;

SELECT * FROM SalesOrder;

-- ==========================================
-- 7. TRUY VAN BANG EXCEPT
-- Khach hang chi dat hang nam 2028
-- Trong khoang nam 2025 - 2030
-- ==========================================

SELECT C.custId, C.companyName
FROM Customer C
WHERE C.custId IN (

    SELECT custId
    FROM SalesOrder
    WHERE YEAR(orderDate) BETWEEN 2025 AND 2030

    EXCEPT

    SELECT custId
    FROM SalesOrder
    WHERE YEAR(orderDate) BETWEEN 2025 AND 2030
    AND YEAR(orderDate) != 2028

);

-- ==========================================
-- 8. KET QUA MONG DOI
-- ==========================================

-- C01 - Company A
-- C05 - Company E
