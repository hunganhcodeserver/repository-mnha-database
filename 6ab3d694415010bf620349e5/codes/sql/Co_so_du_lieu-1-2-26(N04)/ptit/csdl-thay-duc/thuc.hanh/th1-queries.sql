create table Months(
    mid int primary key,
    month text);

create table Carriers (
    cid text primary key,
    name text);

create table Weekdays(
    did int primary key,
    day_of_week text);

create table Flights(
    fid int primary key,
    year int,
    month_id int references Months(mid),
    day_of_month int,
    day_of_week_id int references Weekdays(did),
    carrier_id text references Carriers(cid),
    flight_num int,
    origin_city text,
    origin_state text,
    dest_city text,
    dest_state text,
    departure_delay int,
    taxi_out int,
    arrival_delay int,
    canceled int,
    actual_time int,
    distance int);

PRAGMA foreign_keys=ON;
.mode csv
.import weekdays.csv Weekdays
.import months.csv Months
.import carriers.csv Carriers
.import flights-small.csv Flights
SELECT DISTINCT f.flight_num from Flights f
   JOIN Carriers c ON c.cid = f.carrier_id
   JOIN Weekdays w ON w.did = f.day_of_week_id
   WHERE c.name = 'Alaska Airlines Inc.'
   AND origin_city = 'Seattle WA'
   AND dest_city = 'Boston MA'
   AND w.day_of_week = 'Monday';
-- chọn các giá trị ở cột   f.flight_num  tại bảng Flights f
-- giá trị ở cột origin_city = 'Seattle WA'
-- giá trị ở cột dest_city = 'Boston MA'
-- giá trị ở cột w.day_of_week = 'Monday'
--kết quả in ra: 12 - 24 - 734

SELECT 
c.name, 
f1.origin_city, 
f1.fid,
f1.dest_city,
f1.actual_time,
f2.origin_city,
f2.fid,
f2.dest_city,
f2.actual_time,
f1.actual_time + F2.actual_time as total_flight_time
FROM Flights f1
JOIN Flights f2
ON f1.dest_city = f2.origin_city
AND f1.day_of_month = f2.day_of_month
AND f1.month_id = f2.month_id
AND f1.year = f2.year
AND f1.carrier_id = f2.carrier_id
JOIN Weekdays w
ON f1.day_of_week_id = w.did
JOIN Carriers c
ON f1.carrier_id = c.cid
JOIN Months m
ON f1.month_id = m.mid

WHERE F1.origin_city = "Seattle WA"
AND F2.dest_city = "Boston MA"
AND F1.day_of_month = 15
AND M.month = "July"
AND F1.year = 2015
AND total_flight_time < 420;


SELECT day_of_week, AVG(F.arrival_delay) arrival_delay
FROM Flights f
JOIN Weekdays w 
ON w.did = f.day_of_week_id
GROUP BY w.did
ORDER BY arrival_delay DESC
LIMIT 1;
SELECT c.name, AVG(f.cancelled) cancelled_percentage
FROM Flights f
JOIN Carriers c 
ON c.cid = f.carrier_id
WHERE f.origin_city = 'Seattle WA'
GROUP BY c.cid
HAVING cancelled_percentage > 0.005
ORDER BY cancelled_percentage ASC;
