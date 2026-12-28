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