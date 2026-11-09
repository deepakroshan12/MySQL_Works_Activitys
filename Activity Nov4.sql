create database swiggy_db;
use swiggy_db;
create table orders(
order_id int,
customer_id int,
food varchar(40),
Price int
);
describe orders;
insert into orders values
(100,1,"briyani",190),
(101,2,"parotta",150),
(102,3,"pasta",200),
(103,4,"pepsi",50),
(104,5,"cococola",45),
(105,6,"rice",120),
(106,1,"grill",220),
(107,1,"pepsi",55),
(108,3,"chilli chicken",200),
(109,6,"fanta",30),
(110,4,"tandoori",360);
select * from orders;
-- DML
update orders set food = "BBQ" where order_id =106;
set sql_safe_updates = 0;
update orders set food = "BBQ" where customer_id =1;
update orders set food = "Burger" where order_id =102;
delete from orders where customer_id =5;
delete from orders where order_id = 109;
-- DQL
select customer_id, food from orders;
select * from orders where price>100;
select * from orders where food="BBQ";
select * from orders order by price;
select * from orders order by price desc;
select * from orders order by food desc;
select * from orders order by food;