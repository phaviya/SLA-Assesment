create database Myschool;
use Myschool;

create table student(
student_id int,
student_name varchar(28),
student_age int,
student_salary bigint,
student_email varchar(50));

insert into student value
(1,"dharun",30,25000,"dharun@gmail.com"),
(2,"kaveena",20,15000,"kaveena@gmail.com"),
(3,"nikesh",28,40000,"nikesh@gmail.com"),
(4,"radha",26,28000,"radha@gmail.com"),
(5,"kaviya",29,35000,"kaviya@gmail.com");


alter table student add constraint unique_email unique(student_email);
alter table student modify student_name varchar(28) Not null;
alter table student modify student_name varchar (28) null;
select* from student;
desc student;

 -- check constraint student age greater tha 18
 
alter table student add constraint check_age check (student_age>18);

-- Default constraint with the value chennai

alter table student add city varchar(50);
alter table student modify city varchar(50) default 'chennai';
insert into student (student_id,student_name,student_age,student_salary,student_email)values
(6,"rahul",34,40000,"rahul@gmail.com");

-- sum,avg,count

select sum(student_salary) from student;
select avg (student_salary) from student;
select count(*) from student;

-- max,min

select max(student_salary) from student;
select min(student_salary) from student;




