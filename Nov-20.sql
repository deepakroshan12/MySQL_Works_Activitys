create database food_delivery;
use food_delivery;

-- create tables
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    signup_date DATE
);
CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    cuisine VARCHAR(50),
    rating DECIMAL(2,1) DEFAULT 3.0
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    order_date DATE,
    order_amount DECIMAL(10,2),
    order_status VARCHAR(30),

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    FOREIGN KEY (restaurant_id)
        REFERENCES restaurants(restaurant_id)
);
CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    item_name VARCHAR(100),
    quantity INT,
    item_price DECIMAL(10,2),

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);

-- insert values
-- table customers
INSERT INTO customers VALUES
(1,'Arun','Chennai','arun@gmail.com','2025-01-10'),
(2,'Priya','Bangalore','priya@gmail.com','2025-02-15'),
(3,'Rahul','Chennai','rahul@gmail.com','2025-03-01'),
(4,'Divya','Hyderabad','divya@gmail.com','2025-03-10'),
(5,'Karthik','Bangalore','karthik@gmail.com','2025-04-05'),
(6,'Sneha','Chennai','sneha@gmail.com','2025-04-20'),
(7,'Vikram','Mumbai','vikram@gmail.com','2025-05-01'),
(8,'Meena','Hyderabad','meena@gmail.com','2025-05-15'),
(9,'Ajay','Pune','ajay@gmail.com','2025-06-01'),
(10,'Nisha','Chennai','nisha@gmail.com','2025-06-15');

-- table restaurants
INSERT INTO restaurants VALUES
(101,'Spicy Kitchen','Chennai','Indian',4.5),
(102,'Pizza World','Bangalore','Italian',4.2),
(103,'Burger Hub','Hyderabad','Fast Food',3.9),
(104,'Wok Express','Chennai','Chinese',4.6),
(105,'Green Bowl','Pune','Healthy',4.7),
(106,'Taco House','Mumbai','Mexican',4.1);

-- table orders
INSERT INTO orders VALUES
(1001,1,101,'2025-07-01',500,'Delivered'),
(1002,2,102,'2025-07-01',800,'Delivered'),
(1003,1,104,'2025-07-02',1200,'Delivered'),
(1004,3,101,'2025-07-02',300,'Cancelled'),
(1005,4,103,'2025-07-03',450,'Delivered'),
(1006,5,102,'2025-07-03',900,'Delivered'),
(1007,2,101,'2025-07-04',700,'Delivered'),
(1008,6,104,'2025-07-04',1500,'Delivered'),
(1009,7,106,'2025-07-05',350,'Pending'),
(1010,8,103,'2025-07-05',600,'Delivered'),
(1011,1,101,'2025-07-06',1000,'Delivered'),
(1012,9,105,'2025-07-06',400,'Cancelled'),
(1013,5,102,'2025-07-07',1100,'Delivered'),
(1014,10,104,'2025-07-07',750,'Delivered'),
(1015,3,101,'2025-07-08',650,'Delivered'),
(1016,6,104,'2025-07-08',950,'Delivered');

-- table order_item 
INSERT INTO order_items VALUES
(1,1001,'Biryani',2,250),
(2,1002,'Pizza',2,400),
(3,1003,'Noodles',3,400),
(4,1004,'Burger',1,300),
(5,1005,'Burger',3,150),
(6,1006,'Pizza',2,450),
(7,1007,'Biryani',2,350),
(8,1008,'Fried Rice',3,500),
(9,1009,'Tacos',2,175),
(10,1010,'Burger',2,300),
(11,1011,'Biryani',2,500),
(12,1012,'Salad',2,200),
(13,1013,'Pizza',2,550),
(14,1014,'Noodles',3,250),
(15,1015,'Biryani',1,650),
(16,1016,'Fried Rice',2,475);

-- Select all the records
select* from customers;
select* from restaurants;
select* from orders;
select* from order_items;

-- dispaly customername and city
select customer_name,city from customers;

-- display unique customer citys
select * from customers where city='chennai';

-- display 5 customers
select * from customers limit 5;

-- find the most recently customer detail
select * from customers order by customer_id limit 3;

-- where 
-- find customer from chennai or banglore 
select * from customers where city = "chennai" or "bangalore";
-- in
select * from customers where city in("chennai","bangalore");

-- find customer whos email is missing
select * from customer where email is null;

-- find customer whos name start with a 
select * from customers where customer_name like"%a";

-- find deliver order abl]obe 500 from restaturt 101 and 104
select * from orders,restaurants where order_amount;

-- change customer_id 1 city to coimbatore
update customers set city = "coimbatore" where customer_id = 1;


-- add phone number column
alter table customers add column Phone varchar(20);
select * from customers;
alter table customers drop column phone;

-- calculate the total order value 
select sum(order_amount) as total_amount from orders;

-- find restaurants more than 2 orders 
select restaurant_id ,count(*) as total_orders from orders
group by restaurant_id having count(*)>2;

-- find the restaurant with average order value above 700
select restaurant_id,avg(order_amount) as average from orders
group by restaurant_id;

-- case when , group by, having,order by
-- categories order amount by 1000  high,above 500 medium , below 500 low 
select order_id,order_amount,
case 
when order_amount>=1000 then 'High Fare'
when order_amount>=500 then 'Medium Fare'
when order_amount<=300 then 'Low Fare'
else 'NA'
end as fare_category from orders;

-- calculate revenue for each restarant

-- create a student table with primary key and replaced name 
create table students(
roll_no int primary key,
student_name varchar(50),
age int,
department varchar(40)
);

-- create a table with a positive price check
create table product(
product_id int primary key,
product_name varchar(50) not null,
price int check(price>0)
);

-- create enrollment table with composite key
create table enrollment(
register_id int,
roll_no int,
age int,
primary key(register_id,roll_no,age)
);

-- show customer name with theri orders
select c.customer_id,c.customer_name,o.order_amount from customers c
join orders o
on c.customer_id = o.customer_id;

-- show customer including without orders
select * from ;

-- show every posible customer and restaurant combination
select c.customer_id,c.customer_name,r.restaurant_id from customers c
cross join orders o
on c.customer_id = o.customer_id;

select c.customer_name,o.order_id
from customers c
left join orders o
on c.customer_id = o.customer_id
union select c.customer_name,o.order_id
from customers c
right join orders o
on c.customer_id = o.customer_id;

-- find the customer who place one order using exists 
select *
from customers c
where exists (
    select 1
    from orders o
    where o.customer_id = c.customer_id
    group by o.customer_id
    having COUNT(o.order_id) > 1
);

-- windows function 
-- divide orders into 4 amount groups
select * ,ntile(4) over(order by order_amount desc) as amount_group from orders;

-- find the top 3 restaurant by the delivered revenue
select * from (
select
r.restaurant_id,r.restaurant_name,order_status,SUM(o.order_amount) as total_revenue,
dense_rank() over (order by SUM(o.order_amount) desc) as Rank_No from restaurants r
join orders o
on r.restaurant_id = o.restaurant_id
where o.order_status = 'Delivered'
group by r.restaurant_id, r.restaurant_name
) as Restaurants
where Rank_No <= 3;

-- list delivered order above 700 using cte

with delivered_order as (select * from orders where order_status="delivered")
select*from delivered_order where order_amount>700;