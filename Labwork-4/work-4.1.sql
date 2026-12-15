# SQL Lab-work 4.1 Solution

show databases;
create database work_4_1;
use work_4_1;

-- *******************************************************
-- Setup :

create table sales (
  id int primary key,
  sales_date date,
  amount decimal(10, 2)
);

insert into sales values
(1, "2026-12-10", 500.00),
(2, "2026-11-15", 700.00),
(3, "2026-10-20", 450.00),
(4, "2026-07-05", 900.00);

create table transactions (
  trans_id int primary key,
  transaction_date date,
  amount decimal(10, 2)
);

insert into transactions values
(1, "2026-01-10", 120.00),
(2, "2026-01-25", 850.00),
(3, "2026-02-05", 300.00),
(4, "2026-02-18", 1500.00);

create table orders (
  order_id int primary key,
  customer_id int,
  order_date datetime,
  delivery_date date
);

insert into orders values
(101, 1, "2026-12-12 10:30:00", "2026-12-15"),
(102, 2, "2026-12-13 14:15:00", "2026-12-17"),
(103, 3, "2025-12-14 09:00:00", "2025-12-18"),
(104, 4, "2025-05-10 11:20:00", "2025-05-14");

create table events (
  event_id int primary key,
  event_name varchar(50),
  event_date date
);

insert into events values
(1, "tech meetup", "2026-12-20"),
(2, "product launch", "2027-01-05"),
(3, "annual gala", "2027-03-10");

create table logs (
  id int primary key,
  timestamp datetime
);

insert into logs values
(1, "2026-12-14 08:15:22"),
(2, "2026-12-14 14:45:10");

create table logins (
  login_id int primary key,
  user_id int,
  login_time datetime
);

insert into logins values
(1, 1, "2026-12-14 09:10:00"),
(2, 2, "2026-12-14 09:25:00"),
(3, 1, "2026-12-14 15:30:00");

create table employees (
  emp_id int primary key,
  name varchar(50),
  email varchar(100),
  join_date date
);

insert into employees values
(1, "alice smith", "alice@charity.org", "2026-10-01"),
(2, "bob jones", "bob@company.com", "2026-08-15"),
(3, "charlie brown", "charlie@school.org", "2025-11-10");

create table customers (
  customer_id int primary key,
  first_name varchar(50),
  last_name varchar(50)
);

insert into customers values
(1, "alex", "taylor"),
(2, "andrew", "clark"),
(3, "brian", "walker");

create table users (
  user_id int primary key,
  username varchar(50),
  email varchar(100)
);

insert into users values
(1, "  john_doe  ", "john@gmail.com"),
(2, "jane_smith   ", "jane@yahoo.com");

create table products (
  product_id int primary key,
  product_code varchar(20),
  product_name varchar(100),
  description varchar(255)
);

insert into products values
(1, "ab12", "wireless mouse", "ergonomic wireless optical mouse"),
(2, "xyz987", "gaming keyboard", "mechanical rgb backlit keyboard"),
(3, "m99", "laptop stand", "adjustable aluminum desk stand");

create table categories (
  category_id int primary key,
  category_name varchar(50)
);

insert into categories values
(1, "eLeCtRoNiCs"),
(2, "fUrNiTuRe"),
(3, "BOOKS");

create table addresses (
  address_id int primary key,
  city varchar(50)
);

insert into addresses values
(1, "new york"),
(2, "london"),
(3, "mumbai");

create table companies (
  company_id int primary key,
  company_name varchar(100)
);

insert into companies values
(1, "acme inc."),
(2, "global tech inc.");

create table contacts (
  contact_id int primary key,
  name varchar(50),
  phone varchar(30)
);

insert into contacts values
(1, "david", "(123) 456-7890"),
(2, "emma", "+91-98765-43210");

create table comments (
  comment_id int primary key,
  comment_text varchar(255)
);

insert into comments values
(1, "great   product   love it"),
(2, "fast delivery   and good   quality");

select * from sales;
select * from transactions;
select * from orders;
select * from events;
select * from logs;
select * from logins;
select * from employees;
select * from customers;
select * from users;
select * from products;
select * from categories;
select * from addresses;
select * from companies;
select * from contacts;
select * from comments;


-- *******************************************************
-- Queries : 
# q.1 retrieve the year, month, and day separately from a sales_date column in the sales table.
select year(sales_date), month(sales_date), day(sales_date) from sales;

# q.2 extract the hour and minute from a timestamp column in the logs table.
select hour(timestamp), minute(timestamp) from logs;

# q.3 format the order_date column to display in dd-mm-yyyy format.
select date_format(order_date, "%d-%m-%Y") from orders;

# q.4 convert a datetime column to only show the date part.
select date(order_date) from orders;

# q.5 retrieve all records where the order was placed on a weekend.
select *from orders where dayname(order_date) in ("Saturday","Sunday");

# q.6 calculate the difference in days between the order date and delivery date in an orders table.
select datediff(delivery_date, order_date) from orders;

# q.7 find the number of employees who joined in the last 6 months.
select count(*) from employees where join_date >= curdate() - interval 6 month;

# q.8 identify customers who have not made a purchase in the last year.
select customer_id from orders group by customer_id
having max(order_date) < curdate() - interval 1 year;

# q.9 retrieve all records where the event date is within the next 30 days.
select *from events where event_date between curdate() and curdate() + interval 30 day;

# q.10 determine the total revenue generated in the last quarter.
select sum(amount) as total_revenue  from sales where sales_date >= curdate() - interval 3 month;

# q.11 identify the most active hour of the day based on login timestamps.
select hour(login_time) as login_hour, count(*) as total_logins from logins
group by hour(login_time) order by total_logins desc limit 1;

# q.12 compare sales performance between the current month and the previous month.
select
	sum(case when month(sales_date) = 12 then amount else 0 end) as current_month,
    sum(case when month(sales_date) = 11 then amount else 0 end) as previous_month
from sales
where year(sales_date) = 2026;

# q.13 retrieve the highest and lowest transaction amounts for each month in a year.
select month(transaction_date) as month, max(amount) as highest, min(amount) as lowest
from transactions group by month;

# q.14 calculate the average time taken for order delivery using datediff().
select avg(datediff(delivery_date, order_date)) as avg_days from orders;

# q.15 find customers whose first purchase was exactly one year ago today.
select customer_id from orders group by customer_id having min(date(order_date)) = curdate() - interval 1 year;

# q.16 combine first and last names from the customers table into a single column as "full name."
select concat(first_name, " ", last_name) as full_name from customers;

# q.17 extract the first three characters from product codes in the products table.
select left(product_code,3) , product_name from products;

# q.18 convert all city names in the addresses table to uppercase.
select upper(city) from addresses;

# q.19 trim any leading or trailing spaces from the username column in the users table.
select trim(username) from users;

# q.20 replace all instances of "inc." with "llc" in the company_name column.
select replace(company_name, "inc.", "llc") from companies;

# q.21 find all email addresses from the employees table that contain ".org".
select email from employees where email like "%.org%";

# q.22 remove special characters from phone numbers in the contacts table.
select regexp_replace(phone, "^[0-9]","") as clean_phone from contacts;

# q.23 standardize product codes by ensuring they are always 8 characters long, padding with zeros if necessary.
select lpad(product_code, 8, "0") from products;

# q.24 extract domain names from email addresses in the users table.
select substring_index(email, "@", -1) as domain from users;

# q.25 identify and fix inconsistencies in capitalization within the categories table.
select concat(upper(left(category_name, 1)), lower(substring(category_name, 2))) as fixed_name from categories;

# q.26 count the number of words in product descriptions in the products table.
select length(trim(description)) - length(replace(trim(description), " ", "")) + 1 as word_count from products;

# q.27 find the most frequently occurring first letter in customer names.
select left(first_name, 1) as first_letter, count(*) as total
from customers
group by left(first_name, 1)
order by total desc limit 1;

# q.28 detect and replace duplicate whitespace characters in comments text fields.
select regexp_replace(comment_text, " +", " ") as clean_comment from comments;

# q.29 generate a slug (url-friendly string) from product names by replacing spaces with hyphens.
select lower(replace(trim(product_name), " ", "-")) as slug from products;

# q.30 extract numeric values from alphanumeric product codes for further analysis.
select regexp_replace(product_code, "[^0-9]", "") as numbers_only from products;