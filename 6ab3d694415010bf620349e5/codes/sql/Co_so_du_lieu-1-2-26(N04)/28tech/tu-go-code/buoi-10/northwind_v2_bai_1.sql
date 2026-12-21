-- select city, count(*) CustomerCount
select city, count(0) CustomerCount
from Customer
group by city
having CustomerCount >= 2