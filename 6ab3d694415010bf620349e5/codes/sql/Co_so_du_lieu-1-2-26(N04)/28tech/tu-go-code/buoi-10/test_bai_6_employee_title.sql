select employeeId, firstName, lastName, titleOfCourtesy,
    case
        when titleOfCourtesy = 'Mr.' then 'Male'
        when titleOfCourtesy in ('Ms.','Mrs.') then 'Female'
        else 'Unknown'
    end as gender
from Employee
order by firstName ASC, lastName DESC, employeeId

-- ASC: tăng dần
-- DESC: giảm dần
