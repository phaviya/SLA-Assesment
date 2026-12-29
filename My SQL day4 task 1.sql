CREATE DATABASE subquery_question;
USE subquery_question;
CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);
INSERT INTO employee (emp_id, emp_name, department, salary)
VALUES
(1, 'Arun', 'IT', 20000),
(2, 'Priya', 'HR', 30000),
(3, 'Kumar', 'IT', 40000),
(4, 'Divya', 'HR', 50000),
(5, 'Ravi', 'Sales', 25000),
(6, 'Ram', 'Sales', 60000);
select * from employee;

-- 1.Find employees earning more than average salary.

select avg(salary) from employee;
select * from employee where salary > (select avg(salary) from employee);

-- 2.Find second highest salary from Employees table.

select max(salary) from employee;
select max(salary) as secondhighestsalary from employee where salary< (select max(salary) from employee);

-- 5.Find employees working in the same department as 'Ravi'.
select department from employee where emp_name="Ravi";
select emp_name,department from employee where department=(select 
department from employee where emp_name="Ravi");
 
 -- 6.Find departments having highest average salary.
 
 SELECT department, AVG(salary) FROM employee GROUP BY department
HAVING AVG(salary) = (SELECT MAX(avg_salary) FROM (SELECT AVG(salary) AS avg_salary FROM employee
GROUP BY department ));
 
 -- 3. Find students whose age is greater than average age of all students.
-- 4. Find customers who placed orders above average order amount.
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    order_amount DECIMAL(10,2)
);
 
 INSERT INTO orders VALUES
(1, 'Arun', 2000),
(2, 'Priya', 5000),
(3, 'Kumar', 3000),
(4, 'Divya', 8000),
(5, 'Ravi', 1500),
(6, 'Ram', 6000);
 SELECT * FROM orders;
 SELECT * FROM orders WHERE order_amount > (SELECT AVG(order_amount) FROM orders);
 -- 3. Find students whose age is greater than average age of all students.
 
 ALTER TABLE employee ADD age INT;
 UPDATE employee SET age = 22 WHERE emp_id = 1;
UPDATE employee SET age = 25 WHERE emp_id = 2;
UPDATE employee SET age = 21 WHERE emp_id = 3;
UPDATE employee SET age = 28 WHERE emp_id = 4;
UPDATE employee SET age = 24 WHERE emp_id = 5;
UPDATE employee SET age = 26 WHERE emp_id = 6;
 
 SELECT * FROM employee;
 
 SELECT * FROM employee WHERE age > (SELECT AVG(age) FROM employee);
 
 
 