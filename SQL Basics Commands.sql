-- DDl
-- Create
create database demo;
use demo;
create table customer(
Customer_id int,
Customer_Name varchar(30),
Address varchar(40),
Email varchar(40),
Mobile_no int
); 

desc customer;

-- add column
alter table customer add alter_mobile_no int;
desc customer;
alter table customer modify Customer_Name varchar(50);
alter table customer drop column Email;
desc customer;

-- rename
rename table customer to customer_table;
show tables;
 
 -- trunket
-- truncate table customer_table;

-- drop database
show databases;
drop database dr_technolgies;
show databases;
