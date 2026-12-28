select CONCAT(A.topping_name, ',', B.topping_name, ',', C.topping_name) as pizza,
    A.cost + B.cost + C.cost as total_cost
from Toppings A
join Toppings B 
on A.topping_name < B.topping_name
join Toppings C 
on B.topping_name < C.topping_name
order by total_cost desc, pizza