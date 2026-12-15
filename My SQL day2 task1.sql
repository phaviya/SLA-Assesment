create database college;
use college;
drop database college;
create table student (
student_id int primary key,
student_name varchar(29) not null,
age int constraint check_age check(age>18),
email varchar(30) unique,
department varchar(20),
phone bigint );
Insert into student values
(1,"madhan",19,"madhan@gmail.com","ML",1234567890),
(2,"madhu",20,"madhu@gmail.com","AI",2234567890),
(3,"mohan",21,"mohan@gmail.com","java",3234567890),
(4,"mano",22,"mano@gmail.com","python",7418738844),
(5,"manju",23,"manju@gmail.com","cloud",5234567890);

update student set department="data science" where student_id=4;
select * from student;