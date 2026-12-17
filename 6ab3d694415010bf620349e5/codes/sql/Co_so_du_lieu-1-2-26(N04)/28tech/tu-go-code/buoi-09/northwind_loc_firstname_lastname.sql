select ContactName,
    TRIM(SUBSTRING_INDEX(ContactName, ', ', 1)) FirstName,
    TRIM(SUBSTRING_INDEX(ContactName, ', ', -1)) LastName
from Customer