select employees.name, employees.salary, departments.department_name
from employees
inner join departments
on employees.department_id = department_id;