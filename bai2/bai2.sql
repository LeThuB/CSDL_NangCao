create database ttnv;
use ttnv;
create table employees(
emp_id int auto_increment primary key, 
full_name varchar (100) not null,
department varchar(50) not null,
salary decimal(12,2) not null
);
insert into employees ( full_name, department, salary)
values
('Nguyen Van An', 'IT', 14000000),
('Tran Thi Binh', 'HR', 12000000),
('Le Van Cuong', 'IT', 18000000),
('Pham Thi Dung', 'Sales', 13000000),
('Hoang Van Em', 'Sales', 14000000),
('Vu Thi Giang', 'HR', 12500000),
('Do Van Hung', 'IT', 20000000),
('Nguyen Thi Lan', 'Marketing', 16000000),
('Bui Van Minh', 'Sales', 13500000),
('Pham Thi Nga', 'Marketing', 17000000);

select * from employees;

select department,
count(*) as TongNV
from employees
group by department;

select department,
avg(salary) as LuongTB
from employees
group by department;
select department, 
count(*) as TongNV
from employees
group by department;
select department,
count(*) as TongNV
from employees
group by department
having count(*)>3;

select department,
avg(salary) as LuongTB
from employees
group by department
having avg(salary)  > 12000000;