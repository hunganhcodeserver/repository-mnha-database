SELECT city, count(*) as counter FROM northwind.employee -- Bước 2
GROUP BY city -- Bước 1
HAVING counter > 1 -- Bước 3
