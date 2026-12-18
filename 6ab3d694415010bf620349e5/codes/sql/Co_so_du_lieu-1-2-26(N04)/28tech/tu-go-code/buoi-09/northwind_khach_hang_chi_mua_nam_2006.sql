select custId, companyName
from Customer
where custId in
(select custId from SalesOrder
except
select custId from SalesOrder
where YEAR(orderDate) != '2006')