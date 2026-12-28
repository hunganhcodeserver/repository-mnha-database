select orderId, shippedDate, requiredDate, DATEDIFF(requiredDate, shippedDate) as diff
from SalesOrder
where DATEDIFF(requiredDate, shippedDate) >= 30