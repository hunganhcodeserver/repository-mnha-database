select custId, contactName, ifnull(fax, 'Chưa có') as Phone
from customer