show databases;
create database work_3_2;
use work_3_2;

################################################################################
# Q.1: CROSS JOIN Tasks

create table products(
	product_id int primary key,
    product_name varchar(50)
);

create table customers(
	customer_id int primary key,
    customer_name varchar(50)
);

insert into products values
(1, "Laptop"),
(2, "Smartphone"),
(3, "Headphones");

insert into customers values
(101, "Alice"),
(102, "Bob"),
(103, "Charlie");

select *from products;
select *from customers;

select c.customer_name, p.product_name
from customers c cross join products p;

-- 2. Create a sales table containing employee_id and a target_goals table with different sales targets. Find all possible assignments of sales targets to employees.
-- [Setup]
create table sales (
    sale_id int primary key,
    employee_id int,
    sale_amount decimal(10, 2)
);

create table target_goals (
    goal_id int primary key,
    target_amount decimal(10, 2)
);

insert into sales values
(1, 201, 5000),
(2, 202, 7500);

insert into target_goals values
(1, 10000),
(2, 20000),
(3, 30000);

select *from sales;
select *from target_goals;

-- [Query]
select distinct s.employee_id, t.target_amount
from sales s cross join target_goals t;

-- 3. Generate all possible pairings of restaurants and available delivery locations from two separate tables.
-- [Setup]
create table restaurants (
    restaurant_id int primary key,
    restaurant_name varchar(50)
);

create table delivery_locations (
    location_id int primary key,
    area_name varchar(50)
);

insert into restaurants values
(1, "Spice Hub"),
(2, "Pizza Corner");

insert into delivery_locations values
(10, "Downtown"),
(20, "Westside"),
(30, "Airport Zone");

select *from restaurants;
select *from delivery_locations;

-- [Query]
select r.restaurant_name, d.area_name
from restaurants r cross join delivery_locations d;

-- 4. Create a list of all possible course-student enrollments, assuming every student can enroll in any course.
-- [Setup]
create table courses (
    course_id int primary key,
    course_name varchar(50)
);

create table students (
    student_id int primary key,
    student_name varchar(50)
);

insert into courses values
(101, "SQL Fundamentals"),
(102, "Python Programming"),
(103, "Data Analytics");

insert into students values
(1, "Rohan"),
(2, "Priya"),
(3, "Karan");

select *from courses;
select *from students;

-- [Query]
select s.student_name, c.course_name
from students s cross join courses c;

-- 5. Given two tables, hotels and seasons, generate all possible price variations for hotels during different seasons.
-- [Setup]
create table hotels (
    hotel_id int primary key,
    hotel_name varchar(50),
    base_price decimal(10, 2)
);

create table seasons (
    season_id int primary key,
    season_name varchar(50),
    price_multiplier decimal(4, 2)
);

insert into hotels values
(1, "Grand Palace", 100),
(2, "Sea View Resort", 150);

insert into seasons values
(1, "Off-Peak", 0.80),
(2, "Regular", 1),
(3, "Peak Holiday", 1.50);

select *from hotels;
select *from seasons;

-- [Query]
select h.hotel_name, s.season_name, (h.base_price * s.price_multiplier) as seasonal_price
from hotels h cross join seasons s;

################################################################################
# Q.2: SELF JOIN Tasks

-- 1. Create an employees table with a manager_id column. Retrieve a list of employees along with their managers using a SELF JOIN.
-- [Setup]
create table employees (
    emp_id int primary key,
    emp_name varchar(50),
    manager_id int,
    foreign key (manager_id) references employees(emp_id)
);

insert into employees values
(1, "Sarah (CEO)", NULL),
(2, "David", 1),
(3, "Emma", 1),
(4, "James", 2),
(5, "Sophia", 2);

select *from employees;

-- [Query]
select e.emp_name as employee, m.emp_name as manager
from employees e left join employees m
on e.manager_id = m.emp_id;

-- 2. Create a customers table where customers refer other customers (referrer_id). Find all customers who were referred by others.
-- [Setup] Add referrer_id to existing customers table from Q.1(1)
alter table customers add column referrer_id int;
alter table customers add foreign key (referrer_id) references customers(customer_id);

update customers set referrer_id = 101 where customer_id = 102;
update customers set referrer_id = 102 where customer_id = 103;

-- [Query]
select c.customer_name as referred_customer, r.customer_name as referred_by
from customers c inner join customers r
on c.referrer_id = r.customer_id;

-- 3. Analyze hierarchical data within an organizations table, retrieving each department and its parent department.
-- [Setup]
create table organizations (
    dept_id int primary key,
    dept_name varchar(50),
    parent_dept_id int,
    foreign key (parent_dept_id) references organizations(dept_id)
);

insert into organizations values
(1, "Head Office", NULL),
(2, "Engineering", 1),
(3, "Backend Team", 2),
(4, "Frontend Team", 2);

select *from organizations;

-- [Query]
select d.dept_name as department, p.dept_name as parent_department
from organizations d left join organizations p
on d.parent_dept_id = p.dept_id;

-- 4. Given a flights table with source_city and destination_city, find all possible connected flight routes.
-- [Setup]
create table flights (
    flight_id int primary key,
    source_city varchar(50),
    destination_city varchar(50)
);

insert into flights values
(101, "Mumbai", "Delhi"),
(102, "Delhi", "Bangalore"),
(103, "Bangalore", "Chennai"),
(104, "Delhi", "Mumbai");

select *from flights;

-- [Query]
select f1.flight_id as first_flight, f1.source_city as origin,
       f1.destination_city as layover_city,
       f2.flight_id as connecting_flight, f2.destination_city as final_destination
from flights f1 inner join flights f2
on f1.destination_city = f2.source_city
where f1.source_city <> f2.destination_city;

-- 5. Find all employees who share the same department or job role within a company.
-- [Setup] Add department and job_role columns to existing employees table
alter table employees add column department varchar(50), add column job_role varchar(50);

update employees set department = "Executive", job_role = "CEO" where emp_id = 1;
update employees set department = "IT", job_role = "Tech Lead" where emp_id = 2;
update employees set department = "Sales", job_role = "Tech Lead" where emp_id = 3;
update employees set department = "IT", job_role = "Developer" where emp_id = 4;
update employees set department = "IT", job_role = "Analyst" where emp_id = 5;

-- [Query]
select e1.emp_name as employee_1, e2.emp_name as employee_2,
       e1.department as dept_1, e2.department as dept_2,
       e1.job_role as role_1, e2.job_role as role_2
from employees e1 inner join employees e2
on (e1.department = e2.department or e1.job_role = e2.job_role)
where e1.emp_id < e2.emp_id;

################################################################################
# Q.3: Real-World Data Analysis with Joins

-- 1. Identify all possible supplier-product relationships by CROSS JOIN using the suppliers and products tables.
-- [Setup] Create suppliers table (reuses products table from Q.1)
create table suppliers (
    supplier_id int primary key,
    supplier_name varchar(50)
);

insert into suppliers values
(1, "TechSource Ltd"),
(2, "Global Electro");

select *from suppliers;

-- [Query]
select s.supplier_name, p.product_name
from suppliers s cross join products p;

-- 2. Generate a combination of all marketing campaigns and potential customer segments using CROSS JOIN.
-- [Setup]
create table marketing_campaigns (
    campaign_id int primary key,
    campaign_name varchar(50)
);

create table customer_segments (
    segment_id int primary key,
    segment_name varchar(50)
);

insert into marketing_campaigns values
(1, "Summer Sale"),
(2, "Festive Discount");

insert into customer_segments values
(1, "Students"),
(2, "Working Professionals"),
(3, "Senior Citizens");

select *from marketing_campaigns;
select *from customer_segments;

-- [Query]
select mc.campaign_name, cs.segment_name
from marketing_campaigns mc cross join customer_segments cs;

-- 3. Find all direct and indirect reporting relationships within an organization using a SELF JOIN.
-- [Query] Reuses employees table from Q.2(1)
select e.emp_name as employee,
       m1.emp_name as direct_manager,
       m2.emp_name as indirect_skip_level_manager
from employees e
left join employees m1 on e.manager_id = m1.emp_id
left join employees m2 on m1.manager_id = m2.emp_id
where e.manager_id is not null;

-- 4. Retrieve a list of customers who placed multiple orders and compare each order with their previous one using a SELF JOIN.
-- [Setup] Create orders table linked to customers from Q.1(1)
create table orders (
    order_id int primary key,
    customer_id int,
    order_date date,
    amount decimal(10, 2),
    foreign key (customer_id) references customers(customer_id)
);

insert into orders values
(501, 101, "2026-10-01", 400),
(502, 101, "2026-10-15", 650),
(503, 102, "2026-10-05", 300),
(504, 102, "2026-11-01", 250),
(505, 103, "2026-11-10", 900); -- Single order (excluded by INNER JOIN)

select *from orders;

-- [Query]
select c.customer_name,
       o2.order_id as previous_order_id, o2.amount as previous_amount,
       o1.order_id as current_order_id, o1.amount as current_amount,
       (o1.amount - o2.amount) as amount_difference
from orders o1
inner join orders o2 on o1.customer_id = o2.customer_id and o1.order_date > o2.order_date
inner join customers c on o1.customer_id = c.customer_id;

-- 5. Identify pairs of students who have enrolled in the same course using a SELF JOIN on the enrollments table.
-- [Setup] Create enrollments table linked to students & courses from Q.1(4)
create table enrollments (
    enrollment_id int primary key,
    student_id int,
    course_id int,
    foreign key (student_id) references students(student_id),
    foreign key (course_id) references courses(course_id)
);

insert into enrollments values
(1, 1, 101), -- Rohan in SQL
(2, 2, 101), -- Priya in SQL
(3, 3, 101), -- Karan in SQL
(4, 1, 102), -- Rohan in Python
(5, 3, 102); -- Karan in Python

select *from enrollments;

-- [Query]
select c.course_name, s1.student_name as student_1, s2.student_name as student_2
from enrollments e1
inner join enrollments e2 on e1.course_id = e2.course_id and e1.student_id < e2.student_id
inner join students s1 on e1.student_id = s1.student_id
inner join students s2 on e2.student_id = s2.student_id
inner join courses c on e1.course_id = c.course_id;