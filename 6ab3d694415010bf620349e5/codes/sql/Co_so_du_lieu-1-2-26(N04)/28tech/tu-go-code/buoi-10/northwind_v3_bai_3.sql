select YEAR(orderDate) OrderYear, MONTH(orderDate) OrderMonth, SUM(freight) as TotalFreight
from SalesOrder
group by LEFT(orderDate, 7), OrderYear, OrderMonth