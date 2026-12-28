select country, avg(freight) as AvgFreight
from SalesOrder as O, Customer as C
where O.custId = C.custId
group by country