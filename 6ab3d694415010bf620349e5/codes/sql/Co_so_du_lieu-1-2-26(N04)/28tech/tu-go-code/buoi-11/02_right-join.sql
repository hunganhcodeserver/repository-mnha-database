-- FULL OUTER JOIN
SELECT *
FROM salesperson s
LEFT JOIN orders o 
ON s.sales_id = o.sales_id 
AND o.region = 'North'
UNION
SELECT *
FROM salesperson s
RIGHT JOIN orders o 
ON s.sales_id = o.sales_id 
AND o.region = 'North';



SELECT *
FROM salesperson s
LEFT JOIN orders o 
ON s.sales_id = o.sales_id 
AND o.region = 'North';



SELECT *
FROM salesperson s
RIGHT JOIN orders o 
ON s.sales_id = o.sales_id 
AND o.region = 'North';


select employees.name, employees.salary, departments.department_name
from employees
right join departments
on employees.department_id = department_id;