-- data contol Language (DCL)
create database bank;
use bank;
create table account(
account_id int,
account_holder varchar(30),
balance decimal(10,2),
branch varchar(30));

grant select,insert on bank.account to "Mysqlclient";
revoke insert on bank.account from "Mysqlclient";
start transaction;
Insert into account values
(101,"Abi",26000,"chennai"),
(102,"prabha",30000,"coimbatore");
savepoint insert1;
update account set balance=50000 where account_id=101;
rollback to savepoint insert1;
commit;
select * from account;
