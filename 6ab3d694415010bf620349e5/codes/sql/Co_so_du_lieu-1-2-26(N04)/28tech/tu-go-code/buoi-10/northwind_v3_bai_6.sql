select orderId, SUM(unitPrice * quantity) as TotalAmount
from OrderDetail
group by orderId
having TotalAmount > 5000