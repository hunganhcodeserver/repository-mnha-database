select custId, companyName, CONCAT(REPLACE(LOWER(companyName), ' ', '_'), '@sql.com') as companyEmail
from Customer