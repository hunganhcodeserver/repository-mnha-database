SELECT OrderID, CustomerID, OrderDate
FROM SalesOrder
ORDER BY YEAR(OrderDate), MONTH(OrderDate);