create database computer;
use computer;
create table student1(
id int,
`name` varchar(30),
age int,
department varchar(25),
city varchar(30));
 Insert into student1 values
(1,"bala",21,"cse","erode"),
(2,"Mala",22,"IT","salem"),
(3,"sheela",23,"AI","Trichy"),
(4,"rita",24,"ECE","chennai"),
(5,"swetha",26,"EEE","coimbatore");
Update student1 set  department="Java" where id=1;
set sql_safe_updates=0;
delete from student1 where ID=3;
select* from student1;
drop  table student1;