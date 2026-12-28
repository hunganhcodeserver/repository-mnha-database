select OrderID, CustID, OrderDate, EmployeeID as SalesRepID
from SalesOrder
where (EmployeeID = 5 OR EmployeeID = 7)
AND OrderDate >= '2007-01-01' AND OrderDate <= '2007-03-31'