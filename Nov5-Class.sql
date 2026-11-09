create database FlowerDB;
use FlowerDB;
create table flowers(
flower_id int,
flower_name varchar(30),
colour varchar(30),
price int,
stock varchar(30)
);
insert into flowers values
(101,"Rose","Red",50,"10"),
(102,"sunflower","yellow",100,"25"),
(103,"Jasmine","white",90,"5"),
(104,"lilly","white",20,"30"),
(105,"Rose","yellow",45,"6");
select * from flowers;
create table Customer_detail(
Customer_ID int,
Customer_Name varchar(30),
City varchar(30),
Phone_No varchar(10)
);
insert into Customer_detail values
(201,"Sanjay","Chennai","9987653123"),
(202,"Karthik","Madurai","8876609889"),
(203,"Shanmugan","Salem","9994000239"),
(204,"Keerthana","banglore","7773987508"),
(205,"sangeetha","Trichy","9940015224");
select * from Customer_detail;
create table Orders(
Order_ID int,
Customer_ID int,
Flowers varchar(30),
Quantity int,
Total_Amount int
);
insert into Orders values 
(1001,12,"Rose",100,1000),
(1002,13,"Lilly",50,599),
(1003,14,"Jasmine",20,250),
(1004,15,"Rose",10,100),
(1005,16,"Sunflower",1000,10999);
select * from Orders;
select * from flowers,Customer_detail,Orders;
desc flowers;
select flower_name,price from flowers;
select * from flowers where price > 25;
select * from flowers where colour = "Red";
select * from flowers where stock < 50;
select * from flowers order by price;
update flowers set price = 20 where flower_id = 101;
set sql_safe_updates=0;
update Customer_detail set City = "trichy" where Customer_ID =204;
select * from Customer_detail;
delete from Customer_detail where Customer_id = 204;
delete from flowers where flower_id = 104;
alter table flowers add flower_type varchar(40);
desc flowers;
alter table flowers modify flower_name varchar(100);
rename table flowers to Flowers_Table;
show tables;
select distinct City from Customer_detail;
select distinct flower_name from Flowers_Table;
select distinct Colour from  Flowers_Table;
select * from Customer_detail limit 2;
select * from Flowers_table order by price desc limit 3;
