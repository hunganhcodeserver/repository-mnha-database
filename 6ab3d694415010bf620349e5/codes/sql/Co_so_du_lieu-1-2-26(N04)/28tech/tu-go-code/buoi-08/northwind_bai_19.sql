-- select *
-- from Customer
-- where contactName REGEXP '^[ABHD]'

select *
from Customer
where contactName LIKE 'A%'
or contactName LIKE 'B%'
or contactName LIKE 'H%'
or contactName LIKE 'D%'