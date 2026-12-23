select product_id, year as first_year, quantity, price
from Sales
where(product_id, year) IN (
    select S.product_id, min(year)
    from Sales as S, Product as P
    where S.product_id = P.product_id
    group by P.product_id
)