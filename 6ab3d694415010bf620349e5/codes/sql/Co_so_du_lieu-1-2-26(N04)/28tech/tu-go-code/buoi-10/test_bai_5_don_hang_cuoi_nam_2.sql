select ROUND(AVG(SalesOrder.custId), 1) as result
from SalesOrder, (
    select custId from Customer where city NOT LIKE 'L%'
) as Customer2
where SalesOrder.custId = Customer2.custId
and YEAR(orderDate) = 2007
and YEAR(shippedDate) = 2008
