select contactName
from Customer
where length(contactName) >= 10
order by length(contactName), custId DESC
limit 1
