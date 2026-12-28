select seat_id 
from Cinema as C1
where C1.free  = 1 and exists (
   select seat_id from  Cinema as C2
   where C2.free  = 1 and ((C2.seat_id = C1.seat_id - 1) or (C2.seat_id = C1.seat_id +1))
)