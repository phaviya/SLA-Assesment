create database hospital;
use hospital;
create table patient(
patient_id int primary key,
patient_name varchar(30) not null,
age int check(age>=1),
email varchar(40) unique,
doctor_id int,
fees int default 500);
insert into patient values
(1,"arun",23,"arun@gmail.com",101,1000),
(2,"sathya",25,"sathya@gmail.com",102,1500),
(3,"Aishu",16,"aishu@gmail.com",103,1200);
select* from patient;