create database Work;
use work;
create table Orders(
Orders_ID int PRIMARY KEY,
Customer_Name varchar(50),
Product_Name varchar(50),
price decimal (10,2)
);
insert into Orders values
(101,"Deepak","TV",75000),
(102,"Hasini","Laptop",45000),
(103,"Gowtham","Fridge",100000),
(104,"Keerthana","Laptop",45000),
(105,"Vasan","Fridge",100000);
create table products(
Product_ID int primary key,
Product_Name varchar(50) not null,
price decimal (10,2)
);
insert into products values
(1,"TV",20000),
(2,"fridge",30000),
(3,"laptop",50000);
select * from products;
create table Customers(
Customer_ID int primary key,
Customer_name varchar(50) not null,
email varchar(50) unique
);
select * from Customers;
insert into Customers values 
(12,"Rajan","rajanvagaiyara@gmailcom"),
(13,"Anbu","anbinegizhchi12@gmailcom");
create table product1(
product_ID int primary key,
product_name varchar(50),
price decimal(10,2) check(price>0)
);
insert into product1 values
(1,"TV",20000),
(2,"fridge",30000),
(3,"laptop",100);
create table orders2(
order_ID int primary key,
Customer_name varchar(50),
order_status varchar(50) default 'pending'
);
drop table orders2;
insert into orders2 values
(101,"Deepak"),
(102,"Hasini");
select * from orders2;
create table orders3(
order_ID int primary key,
product_name varchar(50),
customer_id int , foreign key(Customer_ID) references Customers(Customer_ID)
);
select * from orders3;
insert into orders3 values
(101,"laptop",12);
create table data(
start_date date,
end_date datetime
);
insert into data values
("2026-11-23","2026-12-23 11:20:00");
select * from data;
create table cart_item(
customer_id int,
product_id int,
quantity int not null,
primary key (customer_id,product_id)
);
insert into cart_item values
(12,13,3),
(11,14,2);
