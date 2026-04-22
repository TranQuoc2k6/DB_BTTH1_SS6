create database btth1_ss6;
use btth1_ss6;

create table departments (
	dept_id int primary key auto_increment,
    dept_name varchar(100)
);

insert into departments (dept_name) values
('it'),
('sales'),
('marketing');

create table employees (
	emp_id int primary key,
    emp_name varchar(100),
    dept_id int,
    foreign key (dept_id) references departments (dept_id)
);

insert into employees(emp_id, emp_name, dept_id) values
(101, 'Nguyen Van Tuan', 1),
(102, 'Tran Mai Phuong', 1),
(103, 'Le Quoc Bao', null);

select *
from employees as e
right join departments as d
on e.dept_id = d.dept_id;

