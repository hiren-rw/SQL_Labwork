# SQL Lab-work 4.2 Solution

show databases;
create database work_4_2;
use work_4_2;

-- *******************************************************
-- Required Tables

# 1. orders Table :
create table orders (
	order_id int primary key,
	customer_id int,
	order_date date,
	amount decimal(10, 2)
);

insert into orders values
(101, 1, "2026-01-10", 250),
(102, 2, "2026-01-12", 450),
(103, 1, "2026-01-15", 300),
(104, 3, "2026-01-18", 700),
(105, 2, "2026-01-20", 250),
(106, 1, "2026-01-25", 150);

# 2. sales Table :
create table sales (
	sale_id int primary key,
	product_id int,
	category varchar(50),
	region varchar(50),
	sale_date date,
	sales decimal(10, 2)
);

insert into sales values
(1, 201, "Electronics", "North", "2026-02-01", 1200),
(2, 201, "Electronics", "South", "2026-02-02", 800),
(3, 202, "Electronics", "North", "2026-02-03", 1500),
(4, 203, "Furniture", "East", "2026-02-01", 600),
(5, 203, "Furniture", "West", "2026-02-04", 900),
(6, 204, "Furniture", "East", "2026-02-05", 450);

# 3. employees Table :
create table employees (
	emp_id int primary key,
	emp_name varchar(50),
	department varchar(50),
	salary decimal(10, 2)
);

insert into employees values
(1, "Amit", "IT", 80000),
(2, "Priya", "IT", 95000),
(3, "Rahul", "IT", 75000),
(4, "Sneha", "HR", 60000),
(5, "Vikas", "HR", 65000),
(6, "Neha", "Sales", 70000);

# 4. products Table :
create table products (
	product_id int primary key,
	product_name varchar(50),
	category varchar(50),
	sales decimal(10, 2)
);

insert into products values
(201, "Laptop", "Electronics", 5000),
(202, "Smartphone", "Electronics", 7500),
(203, "Headphones", "Electronics", 2000),
(204, "Smartwatch", "Electronics", 3500),
(205, "Office Chair","Furniture", 4200),
(206, "Desk", "Furniture", 6100),
(207, "Bookshelf", "Furniture", 1800),
(208, "Sofa", "Furniture", 8900);

select *from orders;
select *from sales;
select *from employees;
select *from products;

-- *******************************************************
-- Solutions :

# Q.1 Basic Window Function Tasks :
# 1. Assign a row number to each order based on order date (most recent first):
select *,row_number() over(order by order_date desc) as row_num
from orders;

# 2. Running total of sales for each product category:
select *, sum(sales) over(partition by category order by sale_date) as running_total
from sales;

# 3. Average salary per department keeping individual salaries visible:
select *, avg(salary) over(partition by department) as avg_dept_salary
from employees;

# 4. Rank customers by total purchase amount (ties get the same rank):
select customer_id, sum(amount) as total_purchase,
	rank() over(order by sum(amount) desc) as customer_rank
from orders
group by customer_id;

# 5. Difference between each order's sales and its category average:
select *, sales - avg(sales) over(partition by category) as diff_avg
from sales;


# Q.2 Intermediate Window Function Tasks :
# 1. Top 3 highest-selling products per category:
with ranked_products as (
    select *, dense_rank() over (partition by category order by sales desc) as rnk 
    from products
)
select * from ranked_products where rnk <= 3;

# 2. Percentage contribution of each employee's salary to department total:
select *, round((salary * 100.0) / sum(salary) over (partition by department), 2) as pct_contribution 
from employees;

# 3. Previous and next order date for each customer:
select customer_id, order_date,
       lag(order_date) over (partition by customer_id order by order_date) as prev_order,
       lead(order_date) over (partition by customer_id order by order_date) as next_order
from orders;

# 4. Moving average of sales over the last 7 days for each product:
select product_id, sale_date, sales,
       avg(sales) over (partition by product_id order by sale_date rows between 6 preceding and current row) as moving_avg_7d
from sales;

# 5. Highest and lowest sales for each region keeping all records visible:
select *, 
       max(sales) over (partition by region) as max_region_sales,
       min(sales) over (partition by region) as min_region_sales
from sales;
