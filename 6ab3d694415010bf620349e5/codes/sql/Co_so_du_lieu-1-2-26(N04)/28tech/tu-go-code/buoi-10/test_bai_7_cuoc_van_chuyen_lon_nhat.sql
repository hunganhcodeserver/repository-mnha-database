select ROUND(max(freight), 2) as max_freight
from SalesOrder
where shipperId in (2, 3)
