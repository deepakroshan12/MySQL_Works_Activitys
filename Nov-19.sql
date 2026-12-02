create database Restaurants;
use Restaurants;
-- Customers
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);
-- Restaurants
CREATE TABLE Restaurants_name (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(50),
    cuisine VARCHAR(50),
    city VARCHAR(50)
);
-- Orders
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    order_amount DECIMAL(10,2),
    order_date DATE,
    status VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants_name(restaurant_id)
);

-- Customers
INSERT INTO Customers VALUES
(1,'Arun','Chennai'),
(2,'Bala','Coimbatore'),
(3,'Charan','Chennai'),
(4,'Divya','Madurai'),
(5,'Ezhil','Bangalore'),
(6,'Farah','Chennai');
-- Restaurants
INSERT INTO Restaurants_name VALUES
(101,'A2B','South Indian','Chennai'),
(102,'Dominos','Pizza','Chennai'),
(103,'SS Hyderabad','Biryani','Coimbatore'),
(104,'Burger King','Fast Food','Bangalore'),
(105,'Anjappar','Chettinad','Madurai');
-- Orders
INSERT INTO Orders VALUES
(1001,1,101,250,'2026-11-01','Delivered'),
(1002,1,102,450,'2026-11-02','Delivered'),
(1003,2,103,600,'2026-11-03','Delivered'),
(1004,2,103,300,'2026-11-04','Cancelled'),
(1005,3,101,350,'2026-11-05','Delivered'),
(1006,3,102,700,'2026-11-06','Delivered'),
(1007,4,105,500,'2026-11-07','Pending'),
(1008,4,105,400,'2026-11-08','Delivered'),
(1009,5,104,800,'2026-11-09','Delivered'),
(1010,5,104,250,'2026-11-10','Delivered'),
(1011,6,101,150,'2026-11-11','Cancelled'),
(1012,6,102,550,'2026-11-12','Delivered');
-- CTE.
-- display all delivered orders
with delivered_order as (select * from orders where status = "delivered" ) select * from delivered_order where order_amount>500;
-- calculate the delivered status find total.
with Delivered_status as (select customer_id,status, sum(order_amount) as total from orders where status = "delivered" group by customer_id) select * from Delivered_status;

-- having
with Delivered_status as (select customer_id,status, sum(order_amount) as total from orders where status = "delivered"  group by customer_id having sum(order_amount)>=600) select * from Delivered_status;
-- type 5 using join
with Delivered_status as (select customer_id,status, sum(order_amount) as total from orders where status = "delivered"  group by customer_id having sum(order_amount)>=600)
select c.customer_id,c.customer_name,cs.total
from customers c
join  Delivered_status cs
on c.customer_id=cs.customer_id;

-- multiple CTE
-- calculate the delivered status find total.
with Delivered_status as (
select customer_id,status, sum(order_amount) as total from orders 
where status = "delivered" ),
High_spending as(
select * from Delivered_status
where total >=500)
select c.customer_name, h.total
from customers c
join High_spending h on c.customer_id=h.customer_id;

-- 
WITH Delivered_status AS (
    SELECT 
        customer_id,
        SUM(order_amount) AS total
    FROM orders
    WHERE status = 'delivered'
    GROUP BY customer_id
),
High_spending AS (
    SELECT *,
           dense_rank() OVER(ORDER BY total DESC) AS rank_list
    FROM Delivered_status
)
SELECT c.customer_name,h.total,h.rank_list
FROM customers c
JOIN High_spending h
ON c.customer_id = h.customer_id;
-- find restarunts having more than 1 order using cte and group by 
with Restaurant_Orders as (
select restaurant_id,COUNT(order_id) as total_orders from Orders group by restaurant_id having COUNT(order_id) > 1
)
select r.restaurant_name, ro.total_orders
from Restaurants_name r
join Restaurant_Orders ro
on r.restaurant_id = ro.restaurant_id;
