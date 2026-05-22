-- analysis
 -- route wise flight analysis
use flight_analysis;

select * from Airport;
select * from Airline;
select * from Flight;
select * from city;

select * from Flightmetrics;
drop table flightmetrics;


create table flightmetrics as 
select Airline_id, Passengers, Freight, Mail 
from meta_base;


desc meta_base;

select * from meta_base;

describe city;

insert into City(City_name, State_abr, State_NM)
select distinct
origin_City_name,
origin_State_abr,
origin_State_NM
from meta_base mb 
where not exists(
select 1 from City c
where c.City_name = mb.origin_City_name
);


insert into flight(Airline_id,
origin_Airport_id, Dest_Airport_id, distance,
distance_group, year, Quarter, month, class)
select 
Airline_id,
origin_Airport_id, Dest_Airport_id, distance,
distance_group, year, Quarter, month, class from meta_base;


select * from flight;

select * from flightmetrics;

insert into flightmetrics(Flight_id, Passengers, Freight, Mail)
select
Airline_id, Passengers, Freight, Mail from meta_base;



select * from meta_base;

select 
f.origin_Airport_Id,
f.dest_Airport_Id,
a1.City_name as origin_city,
-- a2.City_name as dest_city,
sum(fm.Passengers) as Total_Pass
from flight f
join flightmetrics fm on f.flight_id = fm.airline_id
join airport a1 on f.origin_Airport_id = a1.Airport_id
-- join airport a2 on f.dest_Airport_id = a2.Airport_id
group by f.origin_airport_id, f.dest_airport_id, a1.City_name
order by Total_Pass desc
limit 7;



-- total passengers served in the duration--

select 
f.year,
f.month,
sum(fm.Passengers) as Total_Passengers
from flight f
join flightmetrics fm on f.flight_id = fm.airline_id
group by f.year , f.month
order by f.year, f.month
limit 5;


-- determine average passengers per flight for various routes and for airport--

use flight_analysis;
select
f.origin_Airport_id,
a.City_name as origin_city,
count(f.flight_id) as Total_flights, 
sum(fm.Passengers) as Total_Passengers,
round(avg(fm.Passengers),2) as avg_passengers_per_flight

from flight f
join flightmetrics fm on f.flight_id = fm.airline_id
join Airport a on f.origin_Airport_id = a.Airport_id
group by f.origin_Airport_id , a.City_name
order by Avg_passengers_per_flight desc;

-- Average Passengers per destination city

select 
f.dest_Airport_id,
a.City_name as dest_city,
count(f.flight_id) as Total_flights, 
sum(fm.Passengers) as Total_Passengers,
round(avg(fm.Passengers),2) as avg_passengers_per_flight

from flight f
join flightmetrics fm on f.flight_id = fm.airline_id
join Airport a on f.origin_Airport_id = a.Airport_id
group by f.dest_Airport_id , a.City_name
order by Avg_passengers_per_flight desc;

-- compare passenger numbers across origin cities to identify top-performing airports
-- total passengers and total no. of flights

select
a.City_Name as origin_city,
sum(fm.PAssengers) as Total_Passengers,
count(f.flight_id) as Total_flights
from Flight f
join flightmetrics fm on f.flight_id = fm.airline_id
join Airport a on f.origin_Airport_id
group by a.City_Name 
order by Total_flights desc;

select 
a.City_Name as dest_city,
sum(fm.Passengers) as Total_Passengers,
count(f.flight_id) as Total_flights
from Flight f
join flightmetrics fm on f.flight_id = fm.airline_id
join Airport a on f.dest_Airport_id = a.Airport_id
group by a.City_Name
order by Total_flights desc;

select * from city;

-- correlation between poplutaion and Air traffic;

-- City Vs Population

use flight_analysis;

-- analysis of the relation b/w city population and airport traffic

select 
c.City_name,
sum(fm.Passengers) as total_passengers
from city c
join Airport a on a.City_name = c.City_name
join Flight f on f.origin_Airport_id = a.Airport_id
join flightmetrics fm on f.flight_id = fm.airline_id
group by c.City_name
order by total_passengers desc;


select 
c.city_name,
c.Population,
sum(fm.Passengers)as Total_Passengers,
round(sum(fm.Passengers)/c.Population,2) as Pass_pop_ratio
from City
join Airport a on a.city_name = c.city_name
join flight f on f.origin_Airport = a.Airport_id
join flightmetrics fm on f.flight_id = fm.flight_id
group by c.city_name, c.population
order by Pass_pop_ratio desc;


 -- THANK YOU..

