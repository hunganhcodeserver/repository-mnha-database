select orderId, freight from salesorder
order by freight desc
limit 5 offset 5

-- offset = (page - 1) * pageSize