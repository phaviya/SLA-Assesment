create database Emp;
use Emp;
create table employee(
emp_id int,
emp_name varchar(30),
salary bigint,
joining_date date,
city varchar(30));
Insert into employee values
(1,"sita",30000,'2026-11-11',"chennai"),
(2,"Ram",40000,'2026-11-12',"coimbatore"),
(3,"Janu",50000,'2026-10-11',"chennai"),
(4,"Malar",25000,'2026-10-14',"salem"),
(5,"vijay",10000,'2026-11-16',"Erode");
select *from employee;
set sql_safe_updates=0;
update employee set salary=80000 where emp_id=4;
delete from employee where emp_id=5;
alter table employee add experience int;
alter table employee modify  salary decimal(10,2);
desc employee;

