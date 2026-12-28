select employeeId, firstname, lastname, TIMESTAMPDIFF(YEAR, birthDate, NOW()) Age
from employee