-- select custId, companyName
-- from Customer
-- where custId in
-- (select custId from SalesOrder
-- except
-- select custId from SalesOrder
-- where YEAR(orderDate) != '2006')



select C.custId, companyName
from Customer as C,
(
select custId from SalesOrder
except
select custId from SalesOrder
where YEAR(orderDate) != '2006'
) as TMP 
where C.custId = TMP.custId