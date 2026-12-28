select employeeID, lastname, firstname, title, birthDate
from Employee
-- where birthDate >= '1950-01-01' and birthDate <= '1965-12-31'
where birthDate >= '1950-01-01' and birthDate < '1966-01-01'
-- where birthDate between '1950-01-01' and '1965-12-31'