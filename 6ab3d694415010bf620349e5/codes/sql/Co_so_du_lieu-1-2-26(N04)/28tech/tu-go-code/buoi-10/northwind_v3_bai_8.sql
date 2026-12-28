select orderId, orderDate, DATEDIFF('2025-03-26', orderDate) DaysPassed
from SalesOrder