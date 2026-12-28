select employeeId, lastname, LENGTH(lastname) as NameLength
from Employee
order by NameLength desc
limit 1