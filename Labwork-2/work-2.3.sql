use company_db;

-- Q.1: Primary Key on employees 

-- 1. create the employees table
create table employees3 (
    emp_id int primary key,
    emp_name varchar(50),
    position varchar(50),
    salary decimal(10, 2)
);

-- 2. insert 5 records
insert into employees3 values
(101, 'amit', 'manager', 75000.00),
(102, 'neha', 'developer', 60000.00),
(103, 'rohan', 'designer', 50000.00),
(104, 'priya', 'analyst', 55000.00),
(105, 'karan', 'tester', 45000.00);

-- 3. try inserting a duplicate emp_id (101 already exists)
insert into employees3 values (101, 'sneha', 'hr', 48000.00);


# Q.2: Add Primary Key using alter table

-- 1. create departments table without primary key
create table departments3 (
    dept_id int,
    dept_name varchar(50)
);

-- 2. add primary key to dept_id
alter table departments3 add primary key (dept_id);


# Q.3: Composite Primary Key (project_assignments

-- 1. create project_assignments table
create table project_assignments (
    emp_id int,
    project_id int,
    assigned_date date,
    primary key (emp_id, project_id)
);

-- 2. insert 3 records with unique combinations
insert into project_assignments values
(101, 1, '2026-11-01'),
(101, 2, '2026-11-02'),
(102, 1, '2026-11-03');


# Q.4: Composite Primary Key (student_enrollments

-- 1. create student_enrollments table
create table student_enrollments (
    student_id int,
    course_id int,
    enrollment_date date,
    primary key (student_id, course_id)
);

-- 2. insert 3 unique combinations
insert into student_enrollments values
(1, 10, '2026-08-01'),
(1, 20, '2026-08-02'),
(2, 10, '2026-08-03');

-- 3. try inserting a duplicate combination (1, 10)
insert into student_enrollments values (1, 10, '2026-08-05');


# Q.5: Foreign Key Relationship (departments and employees)

-- drop earlier tables first so we can recreate them cleanly
drop table if exists employees3;
drop table if exists departments3;

-- 1. create departments table
create table departments3 (
    dept_id int primary key,
    dept_name varchar(50)
);

-- 2. create employees table with foreign key
create table employees3 (
    emp_id int primary key,
    emp_name varchar(50),
    dept_id int,
    foreign key (dept_id) references departments3(dept_id)
);

-- 3. insert 3 records into departments
insert into departments3 values
(1, 'it'),
(2, 'hr'),
(3, 'finance');

-- 4. insert 5 records into employees matching dept_id
insert into employees3 values
(101, 'amit', 1),
(102, 'neha', 1),
(103, 'rohan', 2),
(104, 'priya', 3),
(105, 'karan', 2);


# Q.6: Foreign Key on projects

-- 1. create projects table
create table projects (
    project_id int primary key,
    project_name varchar(50),
    dept_id int,
    foreign key (dept_id) references departments3(dept_id)
);

-- 2. insert 2 projects referencing existing departments
insert into projects values
(501, 'website redesign', 1),
(502, 'payroll system', 3);


# Q.7: on delete cascade

-- 1. drop the existing foreign key (MySQL default name is usually employees_ibfk_1)
alter table employees3 drop foreign key employees3_ibfk_1;

-- 2. add the foreign key back with on delete cascade
alter table employees3
add constraint fk_emp_dept
foreign key (dept_id) references departments3(dept_id) on delete cascade;

-- 3. delete a department (dept_id = 2) and check employees
delete from departments3 where dept_id = 2;

select * from employees3;



# Q.8: tasks Table & 3-Table join

-- 1. create tasks table
create table tasks (
    task_id int primary key,
    task_name varchar(50),
    project_id int,
    foreign key (project_id) references projects(project_id)
);

-- 2. insert tasks linked to existing projects (501 and 502)
insert into tasks values
(1, 'design homepage', 501),
(2, 'setup database', 501),
(3, 'calculate tax module', 502);

-- 3. retrieve task_name, project_name, and dept_name
select 
    t.task_name, 
    p.project_name, 
    d.dept_name
from tasks t
join projects p on t.project_id = p.project_id
join departments3 d on p.dept_id = d.dept_id;


# Q.9: Complete Company Database Simulation

-- drop old tables in child-to-parent order so there are no foreign key conflicts
drop table if exists tasks;
drop table if exists project_assignments;
drop table if exists projects;
drop table if exists employees3;
drop table if exists departments3;

-- 1. create departments (parent table)
create table departments3 (
    dept_id int primary key,
    dept_name varchar(50)
);

-- 2. create employees
create table employees3 (
    emp_id int primary key,
    emp_name varchar(50),
    dept_id int,
    foreign key (dept_id) references departments3(dept_id)
);

-- 3. create projects
create table projects (
    project_id int primary key,
    project_name varchar(50),
    dept_id int,
    foreign key (dept_id) references departments3(dept_id)
);

-- 4. create project_assignments (junction table with composite pk and 2 fks)
create table project_assignments (
    emp_id int,
    project_id int,
    assigned_date date,
    primary key (emp_id, project_id),
    foreign key (emp_id) references employees3(emp_id),
    foreign key (project_id) references projects(project_id)
);

-- 5. insert sample data to simulate the database
insert into departments3 values (1, 'engineering'), (2, 'marketing');

insert into employees3 values (101, 'amit', 1), (102, 'neha', 2);

insert into projects values (501, 'mobile app', 1), (502, 'ad campaign', 2);

insert into project_assignments values
(101, 501, '2026-11-10'),
(102, 502, '2026-11-12');

-- verify everything works together
select 
    e.emp_name, 
    d.dept_name, 
    p.project_name, 
    pa.assigned_date
from project_assignments pa
join employees3 e on pa.emp_id = e.emp_id
join projects p on pa.project_id = p.project_id
join departments3 d on e.dept_id = d.dept_id;
