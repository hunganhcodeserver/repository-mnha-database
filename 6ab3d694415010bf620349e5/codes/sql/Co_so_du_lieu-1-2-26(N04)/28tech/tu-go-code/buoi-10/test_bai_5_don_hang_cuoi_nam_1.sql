select ROUND(AVG(custId), 1) as result
from SalesOrder
where YEAR(orderDate) = 2007
and YEAR(shippedDate) = 2008
and custId in (
    select custId from Customer where city NOT LIKE 'L%'
)
