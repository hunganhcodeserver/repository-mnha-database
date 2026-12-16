select custId, companyName, contactName, city
from Customer
where country IN ('Germany', 'USA', 'France')