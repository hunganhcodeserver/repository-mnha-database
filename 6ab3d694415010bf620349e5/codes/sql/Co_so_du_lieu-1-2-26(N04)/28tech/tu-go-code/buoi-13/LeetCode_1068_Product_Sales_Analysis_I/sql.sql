select P.*, ifnull(sum(S.quantity), 0) as total_quantity
from Product as P
left join Sales as S
on P.product_id = S.product_id
group by P.product_id, P.product_name