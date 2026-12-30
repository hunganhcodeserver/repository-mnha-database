select orderId, orderDate
from SalesOrder SO
where exists (
    select 1 from Employee E
    where SO.employeeId = E.employee
    and firstName = 'Sara'
)