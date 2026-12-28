select C.custId
from customers as C
left join salesperson as SO
on C.custId = SO.custId
where SO.orderId is null