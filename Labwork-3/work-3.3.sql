show databases;
create database work_3_3;
use work_3_3;

################################################################################
# Q.1: Retrieve a list of employees who earn more than the average salary of all employees.

-- [Setup] Create departments & employees tables and insert sample data
create table departments (
    dept_id int primary key,
    dept_name varchar(50)
);

create table employees (
    emp_id int primary key,
    emp_name varchar(50),
    dept_id int,
    salary decimal(10, 2),
    foreign key (dept_id) references departments(dept_id)
);

insert into departments values
(10, "HR"),
(20, "IT"),
(30, "Sales");

insert into employees values
(1, "Alice", 20, 80000),
(2, "Bob", 10, 45000),
(3, "Charlie", 20, 90000),
(4, "Diana", 30, 50000),
(5, "James", 20, 60000),
(6, "Emma", 20, 75000),
(7, "Liam", 20, 65000),
(8, "Sophia", 20, 70000); -- IT now has 6 employees for Q.5

select *from departments;
select *from employees;

-- [Query]
select emp_id, emp_name, salary
from employees
where salary > (select avg(salary) from employees);

################################################################################
# Q.2: Find customers who have placed at least one order in the orders table.

-- [Setup] Create customers & orders tables and insert sample data
create table customers (
    customer_id int primary key,
    customer_name varchar(50)
);

create table orders (
    order_id int primary key,
    customer_id int,
    amount decimal(10, 2),
    foreign key (customer_id) references customers(customer_id)
);

insert into customers values
(101, "Acme Corp"),
(102, "Global Tech"),
(103, "Nexus Ltd"),
(104, "Zenith Inc"); -- Customer with no orders

insert into orders values
(1, 101, 1200),
(2, 102, 500),
(3, 101, 2500),
(4, 103, 800),
(5, 102, 1800),
(6, 101, 300);

select *from customers;
select *from orders;

-- [Query]
select customer_id, customer_name
from customers
where customer_id in (select distinct customer_id from orders);

################################################################################

# Q.3: Identify products that are priced higher than the average product price in the products table.

-- [Setup] Create products table and insert sample data
create table products (
    product_id int primary key,
    product_name varchar(50),
    price decimal(10, 2)
);

insert into products values
(1, "Laptop", 1200),
(2, "Smartphone", 800),
(3, "Headphones", 150),
(4, "Monitor", 400);

select *from products;

-- [Query]
select product_id, product_name, price
from products
where price > (select avg(price) from products);

################################################################################

# Q.4: Retrieve students who scored above the class average in an exam_results table.

-- [Setup] Create exam_results table and insert sample data
create table exam_results (
    student_id int primary key,
    student_name varchar(50),
    section varchar(10),
    marks int
);

insert into exam_results values
(1, "Rohan", "A", 85),
(2, "Priya", "A", 92),
(3, "Karan", "B", 68),
(4, "Neha", "B", 74),
(5, "Amit", "A", 88);

select *from exam_results;

-- [Query]
select student_id, student_name, marks
from exam_results
where marks > (select avg(marks) from exam_results);

################################################################################

# Q.5: Find departments that have more than five employees using a subquery.

-- [Query] Reuses departments and employees tables from Q.1
select dept_id, dept_name
from departments
where dept_id in (
    select dept_id
    from employees
    group by dept_id
    having count(*) > 5
);

################################################################################

# Q.6: Retrieve the names of customers who have purchased the most expensive product from the orders table.

-- [Setup] Link orders table to products table
alter table orders add column product_id int;
alter table orders add foreign key (product_id) references products(product_id);

update orders set product_id = 1 where order_id in (1, 3); -- Laptop ($1200, most expensive)
update orders set product_id = 2 where order_id = 2;
update orders set product_id = 4 where order_id in (4, 5);
update orders set product_id = 3 where order_id = 6;

-- [Query]
select customer_name
from customers
where customer_id in (
    select customer_id
    from orders
    where product_id = (
        select product_id
        from products
        where price = (select max(price) from products)
    )
);

################################################################################

# Q.7: Find employees who work in the same department as a specific employee using a nested query.

-- [Query] Finding colleagues in the same department as "Alice" (excluding Alice)
select emp_id, emp_name, dept_id
from employees
where dept_id = (
    select dept_id
    from employees
    where emp_name = "Alice"
)
and emp_name <> "Alice";

################################################################################

# Q.8: Identify suppliers who supply at least one product that has been ordered more than 100 times.

-- [Setup] Create suppliers table, link products to suppliers, and add quantity to orders
create table suppliers (
    supplier_id int primary key,
    supplier_name varchar(50)
);

insert into suppliers values
(1, "TechSource Ltd"),
(2, "Global Electro");

select *from suppliers;

alter table products add column supplier_id int;
alter table products add foreign key (supplier_id) references suppliers(supplier_id);

update products set supplier_id = 1 where product_id in (1, 3);
update products set supplier_id = 2 where product_id in (2, 4);

alter table orders add column quantity int;
update orders set quantity = 120 where order_id = 1; -- Product 1 ordered > 100 times
update orders set quantity = 20 where order_id <> 1;

-- [Query]
select supplier_id, supplier_name
from suppliers
where supplier_id in (
    select supplier_id
    from products
    where product_id in (
        select product_id
        from orders
        group by product_id
        having sum(quantity) > 100
    )
);

################################################################################
# Q.9: Retrieve the top 5 most expensive orders placed by customers.

-- [Query] Reuses customers and orders tables
select o.order_id, c.customer_name, o.amount
from orders o
inner join customers c on o.customer_id = c.customer_id
order by o.amount desc
limit 5;

################################################################################

# Q.10: Find movies that have higher ratings than the average rating of a specific genre.

-- [Setup] Create movies table and insert sample data
create table movies (
    movie_id int primary key,
    title varchar(50),
    genre varchar(30),
    rating decimal(3, 1)
);

insert into movies values
(1, "Inception", "Sci-Fi", 8.8),
(2, "Interstellar", "Sci-Fi", 8.7),
(3, "Gravity", "Sci-Fi", 7.7),
(4, "The Dark Knight", "Action", 9.0),
(5, "Mad Max", "Action", 8.1);

select *from movies;

-- [Query] Movies rated higher than the average rating of the "Sci-Fi" genre
select movie_id, title, genre, rating
from movies
where rating > (
    select avg(rating)
    from movies
    where genre = "Sci-Fi"
);

################################################################################

# Q.11: Identify the second highest salary in an employees table without using LIMIT.

-- [Query]
select max(salary) as second_highest_salary
from employees
where salary < (select max(salary) from employees);

################################################################################

# Q.12: Retrieve the names of students who have scored higher than any student in another specific section.

-- [Query] Students from Section "A" who scored higher than ANY student in Section "B"
select student_name, section, marks
from exam_results
where section = "A"
and marks > any (
    select marks
    from exam_results
    where section = "B"
);

################################################################################

# Q.13: Find customers who have not placed any orders using a subquery inside a NOT IN condition.

-- [Query] Reuses customers and orders tables
select customer_id, customer_name
from customers
where customer_id not in (
    select distinct customer_id
    from orders
    where customer_id is not null
);

################################################################################

# Q.14: Retrieve the list of employees whose salaries are greater than the average salary in their department.

-- [Query] Correlated subquery comparing each employee"s salary to their own department"s average
select e1.emp_id, e1.emp_name, e1.dept_id, e1.salary
from employees e1
where e1.salary > (
    select avg(e2.salary)
    from employees e2
    where e2.dept_id = e1.dept_id
);

################################################################################
# Q.15: Identify the best-selling product by finding the product with the highest total sales amount.
-- [Query] Reuses products and orders tables
select product_id, product_name
from products
where product_id = (
	select product_id
	from orders
	group by product_id
	order by sum(amount) desc
	limit 1);