select P.productId, productName
from Product P
join OrderDetail OD
on P.productId = OD.productId
where OD.orderId = 10249;


select P.productId, productName
from Product P
where exists (
    select 1 from OrderDetail OD
    where OD.orderId = 10249
    and OD.productId = P.productId
);
