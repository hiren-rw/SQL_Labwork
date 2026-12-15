# SQL Lab-work 4.3 Solution

show databases;
create database work_4_3;
use work_4_3;

-- *******************************************************
-- Required Tables :

# 1.1 Products Table
create table products (
    product_id int primary key,
    product_name varchar(50),
    price int
);

insert into products values
(1, "Notebook", 50),
(2, "Headphones", 1200),
(3, "Laptop", 45000);

# 1.2 Customers Table
create table customers (
    customer_id int primary key,
    customer_name varchar(50),
    total_purchases int
);

insert into customers values
(1, "Amit", 1),
(2, "Priya", 6),
(3, "Rahul", 15);

# 1.3 Employees Table
create table employees (
    emp_id int primary key,
    emp_name varchar(50),
    experience_years int
);

insert into employees values
(1, "Sneha", 1),
(2, "Vikram", 4),
(3, "Anjali", 9);

# 1.4 Reviews Table
create table reviews (
    review_id int primary key,
    rating int
);

insert into reviews values
(1, 1),
(2, 3),
(3, 4),
(4, 5);

# 1.5 Orders Table
create table orders (
    order_id int primary key,
    order_amount int
);

insert into orders values
(101, 300),
(102, 800),
(103, 2500);

# 2.1 Order Items Table
create table order_items (
    item_id int primary key,
    quantity int
);

insert into order_items values
(1, 2),
(2, 7),
(3, 15);

# 2.2 Deliveries Table
create table deliveries (
    delivery_id int primary key,
    days_late int
);

insert into deliveries values
(1, 0),
(2, 2),
(3, 5),
(4, 10);

# 2.3 Customer Accounts Table
create table customer_accounts (
    account_id int primary key,
    missed_payments int,
    total_transactions int
);

insert into customer_accounts values
(1, 0, 20),
(2, 2, 12),
(3, 5, 8);

# 2.4 Performance Table
create table performance (
    emp_id int primary key,
    base_salary int,
    review_score int
);

insert into performance values
(1, 40000, 5),
(2, 40000, 3),
(3, 40000, 2);

# 2.5 Stores Table
create table stores (
    store_id int primary key,
    store_name varchar(50),
    revenue int,
    expenses int
);

insert into stores values
(1, "North Branch", 500000, 350000),
(2, "East Branch", 300000, 300000),
(3, "West Branch", 220000, 280000);



-- *******************************************************
-- Queies :

# Q.1.1 Categorize products based on price range
select 
    product_name,
    price,
    case 
        when price < 500 then "Low"
        when price between 500 and 5000 then "Medium"
        else "High"
    end as price_category
from products;

# Q.1.2 Assign customer loyalty levels based on total purchases
select 
    customer_name,
    total_purchases,
    case 
        when total_purchases <= 2 then "New"
        when total_purchases between 3 and 10 then "Regular"
        else "VIP"
    end as loyalty_level
from customers;

# Q.1.3 Label employees based on years of experience
select 
    emp_name,
    experience_years,
    case 
        when experience_years < 2 then "Junior"
        when experience_years between 2 and 5 then "Mid-Level"
        else "Senior"
    end as experience_level
from employees;

# Q.1.4 Convert numerical ratings (1-5) into descriptive labels
select 
    review_id,
    rating,
    case 
        when rating in (1, 2) then "Poor"
        when rating = 3 then "Average"
        when rating = 4 then "Good"
        when rating = 5 then "Excellent"
        else "Invalid Rating"
    end as rating_label
from reviews;

# Q.1.5 Determine shipping cost categories based on order amount
select 
    order_id,
    order_amount,
    case 
        when order_amount >= 2000 then "Free"
        when order_amount >= 500 then "Standard"
        else "Express"
    end as shipping_category
from orders;

# Q.2.1 Create a custom discount percentage based on quantity purchased
select 
    item_id,
    quantity,
    case 
        when quantity >= 10 then "20%"
        when quantity >= 5 then "10%"
        else "0%"
    end as discount_percentage
from order_items;

# Q.2.2 Identify overdue orders and classify them based on delay
select 
    delivery_id,
    days_late,
    case 
        when days_late <= 0 then "On Time"
        when days_late between 1 and 3 then "Slightly Late"
        when days_late between 4 and 7 then "Late"
        else "Critical"
    end as delay_status
from deliveries;

# Q.2.3 Assign customers a risk score based on transaction history and payment behaviour
select 
    account_id,
    missed_payments,
    total_transactions,
    case 
        when missed_payments = 0 and total_transactions >= 10 then "Low Risk"
        when missed_payments between 1 and 3 then "Medium Risk"
        else "High Risk"
    end as risk_score
from customer_accounts;

# Q.2.4 Adjust employee bonuses dynamically based on performance review scores
select 
    emp_id,
    base_salary,
    review_score,
    case 
        when review_score = 5 then base_salary * 20 / 100
        when review_score in (3, 4) then base_salary * 10 / 100
        else 0
    end as bonus_amount
from performance;

# Q.2.5 Classify stores based on revenue
select 
    store_name,
    revenue,
    expenses,
    case 
        when revenue > expenses then "Profitable"
        when revenue = expenses then "Breaking Even"
        else "Unprofitable"
    end as store_status
from stores;
