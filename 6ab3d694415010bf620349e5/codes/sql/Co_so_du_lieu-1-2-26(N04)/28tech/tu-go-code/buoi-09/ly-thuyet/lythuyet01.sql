SELECT OrderID, CustID, OrderDate
FROM SalesOrder
ORDER BY YEAR(OrderDate), MONTH(OrderDate);