use company_db;

# Q.1: 1st Normal Form (1NF) 

-- 1. create the initial table
create table orders (
    order_id int primary key,
    customer_name varchar(50),
    products varchar(100),
    order_date date
);

-- 2. insert 3 records with multiple products in one column
insert into orders values
(1, 'Amit', 'Laptop, Mouse', '2026-10-01'),
(2, 'Priya', 'Keyboard, Monitor, Webcam', '2026-10-02'),
(3, 'Rahul', 'Phone, Charger', '2026-10-03');

select *from orders;

-- 3. normalize to 1NF: create order_details so each product gets its own row
create table order_details (
    order_id int,
    product_name varchar(50)
);

insert into order_details values
(1, 'Laptop'),
(1, 'Mouse'),
(2, 'Keyboard'),
(2, 'Monitor'),
(2, 'Webcam'),
(3, 'Phone'),
(3, 'Charger');

select *from order_details;


# Q.2: 2nd Normal Form (2NF)

-- 1. create the unnormalized table
create table student_courses (
    student_id int,
    student_name varchar(50),
    course_id int,
    course_name varchar(50),
    primary key (student_id, course_id)
);

-- 2. insert sample records
insert into student_courses values
(101, 'Neha', 1, 'DBMS'),
(101, 'Neha', 2, 'Python'),
(102, 'Rohan', 1, 'DBMS');

-- 3. normalize to 2NF by splitting into 3 tables
create table students2nf (
    student_id int primary key,
    student_name varchar(50)
);

create table courses (
    course_id int primary key,
    course_name varchar(50)
);

create table student_course_mapping (
    student_id int,
    course_id int,
    primary key (student_id, course_id),
    foreign key (student_id) references students2nf(student_id),
    foreign key (course_id) references courses(course_id)
);

-- insert normalized data
insert into students2nf values (101, 'Neha'), (102, 'Rohan');
insert into courses values (1, 'DBMS'), (2, 'Python');
insert into student_course_mapping values (101, 1), (101, 2), (102, 1);


# Q.3: 3rd Normal Form (3NF)

-- 1. create the unnormalized employees table
create table employees3nf (
    emp_id int primary key,
    emp_name varchar(50),
    department_id int,
    department_name varchar(50),
    manager_name varchar(50)
);

-- 2. insert records
insert into employees3nf values
(1, 'Karan', 10, 'IT', 'Mr. Sharma'),
(2, 'Sneha', 10, 'IT', 'Mr. Sharma'),
(3, 'Vikram', 20, 'HR', 'Ms. Patel');

-- 3. normalize to 3NF by separating department details
create table departments (
    department_id int primary key,
    department_name varchar(50),
    manager_name varchar(50)
);

create table employees_3nf (
    emp_id int primary key,
    emp_name varchar(50),
    department_id int,
    foreign key (department_id) references departments(department_id)
);

-- insert normalized data
insert into departments values (10, 'IT', 'Mr. Sharma'), (20, 'HR', 'Ms. Patel');
insert into employees_3nf values (1, 'Karan', 10), (2, 'Sneha', 10), (3, 'Vikram', 20);


# Q.4: Primary Key Constraint (products)

-- 1. create products table
create table products2 (
    product_id int primary key,
    product_name varchar(50),
    price decimal(10, 2)
);

-- 2. insert 3 valid records
insert into products2 values
(1, 'Laptop', 55000.00),
(2, 'Mouse', 500.00),
(3, 'Keyboard', 1500.00);

-- 3. try inserting a duplicate product_id
insert into products2 values (1, 'Monitor', 12000.00);


# Q.5: Primary Key Constraint (customers)

-- 1. create customers table
create table customers (
    customer_id int primary key,
    customer_name varchar(50),
    email varchar(100)
);

-- 2. insert 3 unique customer records
insert into customers values
(101, 'Amit Desai', 'amit@example.com'),
(102, 'Priya Shah', 'priya@example.com'),
(103, 'Rahul Mehta', 'rahul@example.com');


# Q.6: Foreign Key Constraint (orders)

-- drop Q.1's orders table first so we can reuse the name
drop table if exists orders;

-- 1. create orders table with foreign keys
create table orders (
    order_id int primary key,
    customer_id int,
    product_id int,
    order_date date,
    quantity int,
    foreign key (customer_id) references customers(customer_id),
    foreign key (product_id) references products(product_id)
);

-- 2. insert 3 valid orders
insert into orders values
(501, 101, 1, '2026-11-01', 1),
(502, 102, 2, '2026-11-02', 2),
(503, 101, 3, '2026-11-03', 1);

-- 3. try inserting an invalid customer_id (999 does not exist)
insert into orders values (504, 999, 1, '2026-11-04', 1);


# Q.7: Joins & Aggregate Queries

-- 1. retrieve all orders with customer names and product names using join
select 
    o.order_id, 
    c.customer_name, 
    p.product_name, 
    o.order_date, 
    o.quantity
from orders o
join customers c on o.customer_id = c.customer_id
join products p on o.product_id = p.product_id;

-- 2. count total number of orders placed by each customer
select 
    c.customer_name, 
    count(o.order_id) as total_orders
from customers c
left join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name;

-- 3. calculate total revenue generated for each product
select 
    p.product_name, 
    sum(o.quantity * p.price) as total_revenue
from products p
join orders o on p.product_id = o.product_id
group by p.product_id, p.product_name;


# Q.8: on delete cascade

-- 1. drop existing foreign keys (default MySQL constraint names shown)
alter table orders drop foreign key orders_ibfk_1;
alter table orders drop foreign key orders_ibfk_2;

-- 2. re-add foreign keys with on delete cascade
alter table orders
add constraint fk_customer
foreign key (customer_id) references customers(customer_id) on delete cascade;

alter table orders
add constraint fk_product
foreign key (product_id) references products(product_id) on delete cascade;

-- 3. delete a customer and observe the orders table
delete from customers where customer_id = 101;

select * from orders;