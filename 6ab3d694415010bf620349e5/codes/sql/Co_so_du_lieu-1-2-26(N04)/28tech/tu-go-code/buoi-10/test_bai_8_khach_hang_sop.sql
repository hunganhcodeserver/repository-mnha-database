select custId, contactTitle, city
from Customer
where contactTitle in ('Owner', 'Sales Manager')
