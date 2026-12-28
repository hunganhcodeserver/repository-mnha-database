select seat_id 
from Cinema as C1
where C1.free  = 1 and exists (
   select seat_id from  Cinema as C2
   where C2.free  = 1 and ((C2.seat_id = C1.seat_id - 1) or (C2.seat_id = C1.seat_id +1))
)


-- SELECT c1.seat_id
-- FROM Cinema c1
-- LEFT JOIN Cinema c2 ON c1.seat_id = c2.seat_id + 1
-- LEFT JOIN Cinema c3 ON c1.seat_id = c3.seat_id - 1
-- WHERE c1.free = 1
--   AND (
--     (c2.free = 1) OR
--     (c3.free = 1)
--   )
-- ORDER BY c1.seat_id;