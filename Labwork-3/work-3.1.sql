show databases;
create database work_3;
use work_3;

################################################################################
# Q.1: Understanding Joins with Sample Datasets

-- 1. Create tables and define relationships using dept_id
create table departments(
	dept_id int primary key,
    dept_name varchar(50)
);

create table employees(
	emp_id int,
    emp_name varchar(50),
    dept_id int,
    foreign key (dept_id) references departments(dept_id)
);

-- 2. Populate both tables with sample data:
insert into departments values
(10, "HR"),
(20, "IT"),
(30, "Sales"),
(40, "Marketing");

insert into employees values
(1, "Alice", 20),
(2, "Bob", 10),
(3, "Charlie", 20),
(4, "Diana", NULL),
(5, "James", 30);

select *from employees;
select *from departments;

################################################################################
# Q.2: INNER JOIN Tasks

-- 1. Retrieve a list of employees along with their department names:
select e.emp_id, e.emp_name, d.dept_name
from employees e inner join departments d
on e.dept_id = d.dept_id;

-- 2. Find employees who are assigned to a department (excluding those without a department):
select e.emp_id, e.emp_name, d.dept_name
from employees e inner join departments d
on e.dept_id = d.dept_id;

-- 3. Retrieve all departments that have employees working in them:
select distinct d.dept_id, d.dept_name
from departments d inner join employees e
on d.dept_id = e.dept_id;

-- 4. Join employees with projects to find employees working on projects:
-- [Setup]
create table projects (			-- needed this table 
    project_id int primary key,
    project_name varchar(50)
);

insert into projects (project_id, project_name) values
(101, "Website Redesign"),
(102, "Mobile App"),
(103, "Cloud Migration"); -- Project with no assigned employees

select *from projects;

alter table employees add column project_id int;
alter table employees add foreign key (project_id) references projects(project_id);

update employees set project_id = 101 where emp_id in(1, 3);
update employees set project_id = 102 where emp_id = 2;

-- [Query-2.4]
select e.emp_id, e.emp_name, p.project_name
from employees e inner join projects p
on e.project_id = p.project_id;

################################################################################
# Q.3: LEFT JOIN Tasks

-- 1. Retrieve all employees, including those who are not assigned to any department:
select e.emp_id, e.emp_name, d.dept_name
from employees e left join departments d
on e.dept_id = d.dept_id;

-- 2. Identify employees who do not belong to any department:
select e.emp_id, e.emp_name, d.dept_name
from employees e left join departments d
on e.dept_id = d.dept_id
where d.dept_id is NULL;

-- 3. Retrieve all projects and the employees assigned to them, showing projects even if no employees are assigned:
select p.project_id, p.project_name, e.emp_name
from projects p left join employees e
on p.project_id = e.project_id;

-- 4. Find all customers and their recent purchases, ensuring customers without purchases are still displayed:
-- [Setup] : Create customers & orders tables and insert sample data

alter table employees add primary key(emp_id);
create table Customers(
	customer_id int primary key,
    customer_name varchar(50),
    city varchar(50)
);

create table Orders(
	order_id int primary key,
    customer_id int,
    emp_id int,
    order_date date,
    amount decimal(10, 2),
    foreign key (customer_id) references customers(customer_id),
    foreign key(emp_id) references employees(emp_id)
);

insert into customers values
(301, "Acme Corp", "Mumbai"),
(302, "Global Tech", "Delhi"),
(303, "Nexus Ltd", "Banglore");		-- customers with no orders

insert into orders values
(601, 301, 5, "2026-11-01", 1200),
(602, 302, 1, "2026-11-10", 500),
(603, 301, 3, "2026-11-15", 800);

select *from customers;
select *from orders;

-- [Query-3.4]
select c.customer_id, c.customer_name, o.order_id, o.order_date, o.amount
from customers c left join orders o
on c.customer_id = o.customer_id;

################################################################################
# Q.4: RIGHT JOIN Tasks

-- 1. Retrieve all departments and their employees, ensuring departments without employees are still included:
select d.dept_id, d.dept_name, e.emp_name
from employees e right join departments d
on e.dept_id = d.dept_id;

-- 2. Identify departments that do not have any employees:
select d.dept_id, d.dept_name
from employees e right join departments d
on e.dept_id = d.dept_id
where e.emp_id is NULL;

-- 3. List all project teams and the employees assigned to them, showing all teams even if no employees are assigned:
select p.project_id, p.project_name, e.emp_name
from employees e right join projects p
on e.project_id = p.project_id;

-- 4. Retrieve all sales representatives and their assigned customers, ensuring all representatives are displayed:
-- [Setup] Create sales_reps table, insert data, and link to customers
create table sales_reps(
	rep_id int primary key,
    rep_name varchar(50)
);

insert into sales_reps values
(201, "Sarah"),
(202, "Mike"),
(203, "Emma");

select *from sales_reps;

alter table customers add column rep_id int;
alter table customers add foreign key (rep_id) references sales_reps(rep_id);

update customers set rep_id = 201 where customer_id in (301,303);
update customers set rep_id = 202 where customer_id = 302;

-- [Query-4.4]
select sr.rep_id, sr.rep_name, c.customer_name
from customers c right join sales_reps sr
on c.rep_id = sr.rep_id;

################################################################################
# Q.5: FULL OUTER JOIN Tasks (LEFT JOIN + UNION + RIGHT JOIN)

-- 1. Retrieve all employees and departments, including employees without a department and departments without employees:
select e.emp_id, e.emp_name, d.dept_id, d.dept_name
from employees e left join departments d
on e.dept_id = d.dept_id
union
select e.emp_id, e.emp_name, d.dept_id, d.dept_name
from employees e right join departments d
on e.dept_id = d.dept_id;

-- 2. Identify employees and departments that do not have a matching record in the other table:
select e.emp_id, e.emp_name, d.dept_id, d.dept_name
from employees e left join departments d on e.dept_id = d.dept_id
where d.dept_id is null
union
select e.emp_id, e.emp_name, d.dept_id, d.dept_name
from employees e right join departments d on e.dept_id = d.dept_id
where e.emp_id is null;

-- 3. Retrieve all suppliers and customers from two separate tables, showing all records from both even if there is no match:
-- [Setup] Create suppliers table and insert sample data
create table suppliers(
	supplier_id int primary key,
    supplier_name varchar(50),
    city varchar(50)
);

insert into suppliers values
(401, "Alpha Supplies", "Delhi"),
(402, "Beta Logistics", "Pune"),	-- No customers from pune
(403, "Gamma Materials", "Mumbai");

select *from suppliers;

-- [Query-5.3]
select s.supplier_id, s.supplier_name, s.city, c.customer_id, c.customer_name
from suppliers s left join customers c
on s.city = c.city
union
select s.supplier_id, s.supplier_name, s.city, c.customer_id, c.customer_name
from suppliers s right join customers c
on s.city = c.city;

-- 4. Find all products and sales transactions, ensuring products with no sales and sales with missing product details are included:
-- [Setup] Create products & sales tables and insert sample data
create table products (
    product_id int primary key,
    product_name varchar(50),
    price decimal(10, 2)
);

create table sales (
    sale_id int primary key,
    product_id int,
    sale_amount decimal(10, 2),
    foreign key (product_id) references products(product_id)
);

insert into products values
(501, "Laptop", 1200),
(502, "CRM Software", 500),
(503, "Server Rack", 2500); -- Product with no sales

insert into sales values
(701, 501, 1200),
(702, 502, 500),
(703, NULL, 300); -- Sale with missing product details

select *from products;
select *from sales;

-- [Query-5.4]
select p.product_id, p.product_name, s.sale_id, s.sale_amount
from products p left join sales s on p.product_id = s.product_id
union
select p.product_id, p.product_name, s.sale_id, s.sale_amount
from products p right join sales s on p.product_id = s.product_id;

################################################################################
# Q.6: Multi-Table Joins & Data Analysis Tasks

-- 1. Retrieve a list of employees, their departments, and the projects they are working on:
select e.emp_name, d.dept_name, p.project_name
from employees e
left join departments d on e.dept_id = d.dept_id
left join projects p on e.project_id = p.project_id;

-- 2. Find employees who have made sales, along with their department and customer details:
select e.emp_name, d.dept_name, c.customer_name, o.order_id, o.amount
from employees e
inner join orders o on e.emp_id = o.emp_id
inner join departments d on e.dept_id = d.dept_id
inner join customers c on o.customer_id = c.customer_id;

-- 3. Retrieve a report showing customers, their orders, and the products they have purchased:
-- [Setup] Link orders table to products table
alter table orders add column product_id int;
alter table orders add foreign key (product_id) references products(product_id);

update orders set product_id = 501 where order_id = 601;
update orders set product_id = 502 where order_id in (602, 603);

-- [Query-6.3]
select c.customer_name, o.order_id, o.order_date, pr.product_name, o.amount
from customers c
inner join orders o on c.customer_id = o.customer_id
inner join products pr on o.product_id = pr.product_id;

-- 4. Analyze total sales per department by joining employees, departments, and orders:
select d.dept_name, sum(o.amount) as total_sales
from departments d
inner join employees e on d.dept_id = e.dept_id
inner join orders o on e.emp_id = o.emp_id
group by d.dept_name;