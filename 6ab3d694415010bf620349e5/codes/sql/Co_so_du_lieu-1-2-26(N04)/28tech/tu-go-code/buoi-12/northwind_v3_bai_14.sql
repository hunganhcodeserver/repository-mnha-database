select E.employeeId, E.firstname, E.lastname, YEAR(SO.orderDate) OrderYear, count(*) OrderCount
from Employee as E
join SalesOrder as SO
on E.employeeId = SO.employeeId
group by E.employeeId, E.firstname, E.lastname, YEAR(SO.orderDate)
order by YEAR(SO.orderDate), OrderCount desc