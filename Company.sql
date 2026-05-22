create table departments (
department_id serial primary key,
department_name varchar(100) not null unique
);
create table employees (
emp_id serial primary key,
name varchar(100) not null,
dob date,
department_id int not null references departments(department_id)
);
create table projects (
project_id serial primary key,
project_name varchar(150) not null,
start_date date,
end_date date,
constraint check_date check (end_date >= start_date)
);
create table employeeprojects (
emp_id int references employees(emp_id),
project_id int references projects(project_id),
primary key (emp_id, project_id)
);
