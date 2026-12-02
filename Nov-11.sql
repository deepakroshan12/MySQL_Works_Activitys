Create database Uber;
use Uber;
create table Uber_rides(
Ride_ID int primary key,
Customer_name varchar(50),
Pickup_city varchar(50),
Fare decimal (10,2),
Ride_status varchar(50) default 'pending',
Driver_ID int
);
insert into Uber_rides values
(101,'Arun','Chennai',250,'Completed',501),
(102,'Priya','Banglore',650,'Completed',502),
(103,'Karthik','Chennai',450,'Cancelled',503),
(104,'Divya','Hyderabad',900,'Completed',504),
(105,'Ravi','Chennai',150,'Pending',null),
(106,'Meena','Banglore',750,'Cancelled',505),
(107,'Suresh','Chennai',550,'Completed',506),
(108,'Nila','Hyderabad',300,'Pending',null);
select * from Uber_rides where Customer_name = 'Arun';
select * from Uber_rides where Pickup_city = 'Chennai';
select * from Uber_rides where Driver_ID is null;
select * from Uber_rides where Ride_status = 'Completed' and Fare >300;
select * from Uber_rides where not Ride_status = 'Cancelled';
select * from Uber_rides where Fare > 300;
select * from Uber_rides where Fare < 200;

-- Case when
select Ride_ID,Customer_name,Fare, 
case 
when Fare>=700 then 'High Fare'
when Fare>=500 then 'Medium Fare'
when Fare>=300 then 'Low Fare'
else 'NA'
end as fare_category from Uber_rides;
select Ride_ID,Customer_name,Ride_status,
case
when Ride_status = 'Completed' then 'Successfull'
when Ride_status = 'Pending' then 'Waiting'
when Ride_status = 'Cancelled' then 'Ride Cancelled'
else 'NA'
 end as Ride_On_status from Uber_rides;
 -- in Operator
 select * from Uber_rides where Pickup_city in ('Chennai','Hyderabad');
 -- between
 select * from Uber_rides where Fare between 300 and 500;
 -- like operator
 select * from Uber_rides where Customer_name like 'S%';
 select * from Uber_rides where Customer_name like '%i';
 select * from Uber_rides where Customer_name like '%r%';
 select * from Uber_rides where Customer_name like 'A___';
 select * from Uber_rides where Driver_ID is not null;
 select * from Uber_rides order by fare;
 select * from Uber_rides order by fare desc;
 select * from Uber_rides limit 3;
 select * from Uber_rides order by fare desc limit 3;
 select * from Uber_rides order by ride_ID desc limit 3;
 select * from Uber_rides limit 3 offset 3;
 select distinct pickup_city from Uber_rides;
 select distinct ride_status from uber_rides;
 select distinct fare from uber_rides;
 select distinct pickup_city,ride_status from uber_rides;
 select * from uber_rides order by fare desc limit 2;
 select distinct pickup_city from uber_rides limit 2;
 select * from uber_rides where ride_status = 'Completed' limit 2 offset 2;
 select * from uber_rides where Customer_name = "priya";
 select * from uber_rides where pickup_city = 'banglore';
select * from uber_rides where fare >400;
select * from uber_rides where fare <=300;
select * from uber_rides where ride_status='completed' and pickup_city = 'chennai';
select * from uber_rides where ride_status = 'Completed' or 'pending'; 
select * from uber_rides where not ride_status = 'pending';
SELECT *
FROM uber_rides
WHERE NOT pickup_city = 'Chennai';
select * from uber_rides where pickup_city in ('Chennai','Banglore','hyderabad');
select * from uber_rides where fare between 200 and 600;
select * from uber_rides where customer_name like('s%');
select * from uber_rides where customer_name like ('a%');
select * from uber_rides where customer_name like('%i%');
select * from uber_rides where driver_id is null;
select * from uber_rides where driver_id is not null;
select * from uber_rides order by fare;
select * from uber_rides order by fare desc;
select * from uber_rides order by fare desc limit 2;
select distinct pickup_city from uber_rides;
select distinct ride_status from uber_rides;
select Ride_ID,Customer_name,Fare, 
case 
when Fare>=700 then 'High Fare'
when Fare>=500 then 'Medium Fare'
when Fare>=300 then 'Low Fare'
else 'NA'
end as fare_category from Uber_rides;
drop database uber;