-- select abs(
--     (select max(salary) from Salaries where department = 'Engineering')
--     -
--     (select max(salary) from Salaries where department = 'Marketing')
-- )
-- as salary_difference


select abs(max(A.salary) - max(B.salary)) as salary_difference
from Salaries as A
join Salaries as B
on A.department = 'Engineering'
and B.department = 'Marketing'