select S.user_id, SUM(S.quantity * P.price) as spending
from Sales as S, Product as P
where S.product_id = P.product_id 
group by S.user_id
order by spending DESC, user_id