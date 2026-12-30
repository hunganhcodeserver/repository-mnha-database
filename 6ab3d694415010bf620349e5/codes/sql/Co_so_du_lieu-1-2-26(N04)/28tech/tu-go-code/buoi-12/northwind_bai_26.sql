-- select orderId, orderDate
-- from SalesOrder SO
-- where exists (
--     select 1 from Employee E
--     where SO.employeeId = E.employeeId
--     and firstName = 'Sara'
-- )

select orderId, orderDate
from SalesOrder SO
join (
     select employeeId
     from Employee
     where firstName = 'Sara'
) as E2
where SO.employeeId = E2.employeeId