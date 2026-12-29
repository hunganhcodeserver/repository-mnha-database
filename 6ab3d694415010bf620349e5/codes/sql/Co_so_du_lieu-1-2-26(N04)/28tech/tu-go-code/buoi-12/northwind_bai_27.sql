select P.productId, productName
from Product P
join OrderDetail OD
on P.productId = OD.productId
where OD.orderId = 10249
