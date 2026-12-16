select * 
from Customer as C, SalesOrder as 50
where C.custID = SO.cusrID
and (SO.orderDate BETWEEN '2007-12-01' AND '2007-12-31')
and C.country = 'USA'