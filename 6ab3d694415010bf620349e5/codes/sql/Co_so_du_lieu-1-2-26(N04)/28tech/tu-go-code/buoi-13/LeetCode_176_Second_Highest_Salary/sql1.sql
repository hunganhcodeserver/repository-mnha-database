select salary as SecondHighestSalary
from (
    select distinct salary from Employee
) as T
order by salary desc
limit 1
offset 1