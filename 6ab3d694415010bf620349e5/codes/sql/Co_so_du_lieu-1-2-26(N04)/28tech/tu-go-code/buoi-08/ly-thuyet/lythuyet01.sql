-- truoc nam 1950 -> lau nam
-- 1951 -> 1970 -> trung binh
-- 1970 -> moi

select employeeId, lastname, firstname, birthDate,
case
    when YEAR(birthDate) <= 1950 then 'Lau nam'
    when YEAR(birthDate) <= 1970 then 'Trung binh'
    else 'Moi'
end as exp
from Employee