-- select EU.unique_id, E.name
-- from Employees as E
-- left join EmployeeUNI as EU
-- on EU.id = U.id;

select EU.unique_id, E.name
from EmployeeUNI as EU
right join Employees as E
on EU.id = E.id;