create database product1;
use product1;
create table product(
product_id int,
product_name varchar(30),
price decimal(5,2),
quantity int,
category varchar(20));
insert into product values
(1,"rice",120.10,50,"food"),
(2,"wheat",100.10,40,"flour"),
(3,"soap",60.10,30,"personal care"),
(4,"milk",30.10,45,"diary");
select * from product;
select * from product where price>100;
select * from product where category ="food";
select * from product where quantity between  30 and 40;
select * from product order by price desc;