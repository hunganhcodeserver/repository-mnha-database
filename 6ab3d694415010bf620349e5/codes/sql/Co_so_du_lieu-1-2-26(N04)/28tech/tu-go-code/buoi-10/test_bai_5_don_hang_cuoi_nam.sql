select ROUND(AVG(C.custId), 1) as result
from SalesOrder as O, Customer as C
where O.custId = C.custId
and YEAR(orderDate) = 2007
and YEAR(shippedDate) = 2008
and C.city NOT LIKE 'L%'