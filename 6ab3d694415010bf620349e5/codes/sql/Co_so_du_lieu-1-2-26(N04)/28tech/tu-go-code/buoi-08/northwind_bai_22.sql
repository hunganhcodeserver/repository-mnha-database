select C.*, SO.*
from Customer as C, SalesOrder as SO
where C.custID = SO.custID
and (SO.orderDate BETWEEN '2007-12-01' AND '2007-12-31')
and C.country = 'USA'