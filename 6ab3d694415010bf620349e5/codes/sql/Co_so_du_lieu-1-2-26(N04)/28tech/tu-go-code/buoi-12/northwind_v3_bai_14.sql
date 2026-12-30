-- select E.employeeId, E.firstname, E.lastname, YEAR(SO.orderDate) OrderYear, count(*) OrderCount
-- from Employee as E
-- join SalesOrder as SO
-- on E.employeeId = SO.employeeId
-- group by E.employeeId, E.firstname, E.lastname, YEAR(SO.orderDate)
-- order by YEAR(SO.orderDate), OrderCount desc


select E.employeeId, E.firstname, E.lastname, Stats.OrderYear, Stats.OrderCount
from Employee E
join (
    select employeeId, YEAR(orderDate), OrderYear, count(*) OrderCount
    from SalesOrder
    group by employeeId, YEAR(orderDate)
) as Stats
on E.employeeId = Stats.employeeId
order by Stats.OrderYear, Stats.OrderCount desc