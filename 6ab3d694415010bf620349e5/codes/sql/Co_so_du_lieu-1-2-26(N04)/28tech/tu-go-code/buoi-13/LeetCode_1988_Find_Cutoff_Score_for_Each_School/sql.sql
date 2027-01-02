select S.school_id, ifnull(min(score), -1) as score
from Schools as S
left join Exam as E 
on S.capacity >= E.student_count
group by S.school_id
order by S.school_id