select employee_id, department_id
from Employee E1
where primary_flag = 'Y' or(
    select count(*)
    from Employee E2
    where E2.employee_id = E1.employee_id
    group by E2.employee_id
) = 1