select ROUND(AVG(SalesOrder2.custId), 1) as result
from (
    select custId from SalesOrder
    where YEAR(orderDate) = 2007
    and YEAR(shippedDate) = 2008
) as SalesOrder2, (
    select custId from Customer where city NOT LIKE 'L%'
) as Customer2
where SalesOrder2.custId = Customer2.custId
