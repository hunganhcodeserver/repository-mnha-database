select custId, contactName
from Customer as C
where NOT EXIST(
    select 1 SalesOrder as SO where SO.custId = C.custId
)