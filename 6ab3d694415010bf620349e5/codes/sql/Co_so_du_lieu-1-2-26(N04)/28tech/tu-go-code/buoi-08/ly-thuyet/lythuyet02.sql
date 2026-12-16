SELECT * FROM northwind.customer;

select custID, IFNULL(fax, 'Chua co fax') as note
from Customer