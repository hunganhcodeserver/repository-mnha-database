select YEAR(orderDate) OrderYear, count(*) OrderCount
from SalesOrder
group by OrderYear