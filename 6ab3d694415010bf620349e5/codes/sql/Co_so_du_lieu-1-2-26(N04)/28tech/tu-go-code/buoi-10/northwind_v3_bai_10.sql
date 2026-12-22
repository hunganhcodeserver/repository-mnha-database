select custId, count(*) as OrderCount,
       case
           when count(*) >= 20 then 'VIP'
           when count(*) >= 10 then 'Regular'
           else 'New'
       end as CustomerType
from SalesOrder
group by custId
order by OrderCount desc;