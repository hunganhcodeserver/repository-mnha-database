select SO.employeeId, SUM(OD.quantity*OD.unitPrice*(1-discount)) as TotalRevenue
from SalesOrder SO
join OrderDetail OD
on SO.orderId = OD.orderId
group by SO.employeeId