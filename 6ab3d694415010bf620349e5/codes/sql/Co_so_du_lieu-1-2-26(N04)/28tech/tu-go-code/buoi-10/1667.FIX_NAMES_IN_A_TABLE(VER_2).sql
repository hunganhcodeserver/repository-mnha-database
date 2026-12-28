select user_id,
    case 
        when TRIM(name) = '' then 'Unknown'
        else CONCAT(UPPER(LEFT(TRIM(name), 1)), LOWER(SUBSTRING(TRIM(name), 2)))
    end as name
from Users;


select user_id,
    case 
        when TRIM(name) = '' then 'Unknown'
        else CONCAT(UPPER(LEFT(TRIM(name), 1)), LOWER(SUBSTRING(TRIM(name), 2)))
    end as name
from Users2