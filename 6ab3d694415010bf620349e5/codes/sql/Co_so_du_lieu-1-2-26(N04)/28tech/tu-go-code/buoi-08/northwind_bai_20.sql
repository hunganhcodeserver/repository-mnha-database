-- select *
-- from Customer
-- where contactName LIKE '%a'
-- or contactName LIKE '%b'
-- or contactName LIKE '%h'
-- or contactName LIKE '%d'

select *
from Customer
where contactName REGEXP '[abhd]$'