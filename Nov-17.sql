Create database Amazon_ProductDB;
use Amazon_ProductDB;
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    category VARCHAR(30),
    product VARCHAR(50),
    sale_date DATE,
    amount INT
);
INSERT INTO sales VALUES
(1, 'Electronics', 'iPhone 15', '2026-01-05', 80000),
(2, 'Electronics', 'Echo Dot', '2026-01-12', 5000),
(3, 'Electronics', 'Kindle', '2026-01-20', 12000),
(4, 'Electronics', 'Fire TV Stick', '2026-01-28', 5000),
(5, 'Books', 'Atomic Habits', '2026-01-03', 500),
(6, 'Books', 'Deep Work', '2026-01-15', 600),
(7, 'Books', 'Python Crash Course', '2026-01-25', 600),
(8, 'Books', 'Clean Code', '2026-02-02', 900);
SELECT * FROM sales;
select * from sales as t1 where exists(select 1 from sales t2
where t2.amount=t1.amount and t2.sale_id <> t1.sale_id);

-- find products who's 
select * from sales as t1 where not exists(select 1 from sales t2
where t2.amount=t1.amount and t2.sale_id <> t1.sale_id);

-- Raking "row"
select *, row_number()
over(order by sale_date desc) as R_no
from sales;

-- ranking "rank"
select *, rank()
over(order by sale_date desc) as R_no
from sales;

-- dense rank
select *, dense_rank()
over(order by sale_date desc) as R_no
from sales;

-- ntile
select *, ntile(3)
over() as R_no
from sales;

-- aggregrate function
-- partition by category find the sum () each category
select *, sum(amount) 
over(partition by category) as total_count
from sales;

select *, avg(amount) 
over(partition by category) as total_count
from sales;

select distinct category, count(product) 
over(partition by category) as total_product
from sales;

select *, min(amount) over(partition by category) as min_count, 
max(amount)  over(partition by category) as max_count
from sales;

-- value function
-- first value
select *, first_value(amount) 
over(order by amount desc) as max_value
from sales;

-- last values
select *, first_value(amount) 
over(partition by category order by amount) as max_value
from sales;
select *, last_value(amount) 
over(partition by category) as max_value
from sales;