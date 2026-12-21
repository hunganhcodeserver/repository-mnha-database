select city, count(*) CustomerCount
from Customer
group by city
having CustomerCount >= 2