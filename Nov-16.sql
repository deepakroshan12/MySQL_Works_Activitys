create database AmazonDB;
USE AmazonDB;

-- create table emplyees
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary INT,
    city VARCHAR(30)
);

-- insert values in employees
INSERT INTO employees VALUES
(101, 'Arun', 'IT', 50000, 'Chennai'),
(102, 'Priya', 'HR', 35000, 'Bangalore'),
(103, 'Kumar', 'IT', 60000, 'Chennai'),
(104, 'Divya', 'Finance', 45000, 'Madurai'),
(105, 'Ravi', 'HR', 30000, 'Chennai'),
(106, 'Meena', 'Finance', 55000, 'Bangalore'),
(107, 'Suresh', 'IT', 40000, 'Madurai'),
(108, 'Anu', 'Finance', 70000, 'Chennai');

-- single row subquery 
select avg(salary) from emloyees;

-- find the customers salary more than avg
select * from employees
where salary>
(
select avg(salary) from employees);

-- find the whos's the employee get hight salary
select * from employees
where salary=
(
select max(salary) from employees);

-- multiple row subquery (in,any,all)
select distinct department from employees;
select distinct department from employees where city='chennai';

-- example IN
select * from employees where department in
(select distinct department from employees where city = 'bangalore');

--  find which department hr salary matches in other department
select salary from employees where department = 'hr';

select * from employees 
where salary > all
(select salary from employees where department = 'hr');

-- find avg salary in each department
select avg(salary), department from employees 
group by department;

-- corralated 
select * from employees t1
where salary >(
select avg(salary) from employees t2
where t2.department=t1.department);