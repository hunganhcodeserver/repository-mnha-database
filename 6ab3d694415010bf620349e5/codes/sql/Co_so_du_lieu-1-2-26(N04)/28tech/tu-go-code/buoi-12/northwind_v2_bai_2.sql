select SO.employeeId, SUM() as TotalRevenue
from SalesOrder SO
join OrderDetail OD
on SO.orderId = OD.orderId
order by SO.employeeId