select class
from Courses
group by class
where count(*) >= 5