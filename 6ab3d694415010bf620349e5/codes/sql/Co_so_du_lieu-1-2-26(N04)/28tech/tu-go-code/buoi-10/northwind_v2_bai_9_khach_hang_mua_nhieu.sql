select custId, count(*) as OrderCount
from SalesOrder
group by custId
order by OrderCount desc, custId
limit 5;