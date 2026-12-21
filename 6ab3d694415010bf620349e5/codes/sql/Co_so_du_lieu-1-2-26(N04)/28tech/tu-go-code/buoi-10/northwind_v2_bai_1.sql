-- select city, count(*) CustomerCount
-- select city, count(0) CustomerCount
-- select city, count(1) CustomerCount
-- select city, sum(0) CustomerCount
select city, sum(1) CustomerCount
from Customer
group by city
having CustomerCount >= 2