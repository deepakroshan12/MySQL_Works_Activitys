create database Purchase;
use purchase;
create table customers(
customer_id int primary key,
customer_name varchar(50),
city varchar(30)
);
insert into customers values 
(101, 'Arun', 'Chennai'),
(102, 'Priya', 'Bangalore'),
(103, 'Kumar', 'Hyderabad'),
(104, 'Divya', 'Coimbatore');

-- craete a table named orders
create table orders(
order_id int primary key,
customer_id int, foreign key (customer_id) REFERENCES customers(customer_id),
product varchar(50),
amount decimal(10,2)
);
insert into orders values 
(501, 101, 'Laptop', 50000),
(502, 101, 'Mouse', 1000),
(503, 102, 'Mobile', 20000),
(504, 104, 'Keyboard', 2000);
select * from orders;
select * from customers;

-- customer
select * from customers C
inner join orders O
on c.customer_id=o.customer_id;

select c.customer_name,sum(o.amount) as total_amount
from customers c
inner join orders o
on c.customer_id=o.customer_id
group by c.customer_name;

-- 
select c.customer_name,c.city ,sum(o.amount) as total_amount
from customers c
inner join orders o
on c.customer_id=o.customer_id
group by c.customer_name,c.city;


select c.customer_name,o.product,o.amount from customers c
left join orders o
on c.customer_id=o.customer_id;

-- find the customer who dosent place the order
select c.customer_name,o.product,o.amount from customers c
left join orders o
on c.customer_id=o.customer_id
where o.order_id is null;

-- right join
select c.customer_name,o.product,o.amount from customers c
right join orders o
on c.customer_id=o.customer_id;

select c.customer_name,o.product,o.amount from customers c
right join orders o
on c.customer_id=o.customer_id
where o.order_id is null;

-- cross join
select c.customer_name,o.product from customers c
cross join orders o;

select c.customer_name,o.product,o.amount from customers c
cross join orders o
where o.amount>=10000;

-- self join
select c1.customer_name as group1,c2.customer_name as group2
from customers c1
join customers c2
on c1.customer_id<c2.customer_id;
