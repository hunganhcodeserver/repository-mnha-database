select orderId, custId, orderDate, freight
from SalesOrder
where freight BETWEEN 50 AND 100