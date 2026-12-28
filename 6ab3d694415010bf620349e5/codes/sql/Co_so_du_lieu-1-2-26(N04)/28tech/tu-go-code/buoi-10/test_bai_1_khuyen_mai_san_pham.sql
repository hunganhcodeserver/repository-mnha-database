select orderDetailId, ROUND(unitPrice * quantity * discount, 2) as discountAmount
from OrderDetail
where unitPrice * quantity * discount > 30