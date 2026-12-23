select S.product_id, min(year) as first_year
from Sales as S, Product as P
where S.product_id = P.product_id
group by P.product_id