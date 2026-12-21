-- select custId
-- from Customer
-- except
-- select custID
-- from SalesOrder

select custId
from Customer
where custId not in(
    select custId from SalesOrder
)