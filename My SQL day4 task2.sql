CREATE DATABASE stored_procedure_q1;
USE stored_procedure_q1;
CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT);
INSERT INTO employee VALUES
(1, 'Arun', 'IT', 20000),
(2, 'Priya', 'HR', 30000),
(3, 'Kumar', 'IT', 40000),
(4, 'Divya', 'HR', 50000),
(5, 'Ravi', 'Sales', 25000),
(6, 'Ram', 'Sales', 60000);
SELECT * FROM employee;

-- Stored Procedure: Create a procedure that accepts DepartmentID and returns total employees, average salary, and highest salary. 
DELIMITER $$
CREATE PROCEDURE department_details(
    IN dept_name VARCHAR(50),
    OUT total_emp INT,
    OUT avg_salary DECIMAL(10,2),
    OUT highest_salary INT
)
BEGIN
    SELECT COUNT(*), AVG(salary), MAX(salary)
    INTO total_emp, avg_salary, highest_salary
    FROM employee
    WHERE department = dept_name;
END $$
DELIMITER ;
CALL department_details('IT', @total, @average, @highest);
SELECT @total, @average, @highest;

-- 2. Stored Procedure: Create a procedure that performs employee insertion and display,delete

DELIMITER $$
CREATE PROCEDURE employee_operations(
	IN operation VARCHAR(20),
    IN p_id INT,
    IN p_name VARCHAR(50),
    IN p_dept VARCHAR(50),
    IN p_salary INT
)
BEGIN
       IF operation = 'INSERT' THEN

        INSERT INTO employee
        (emp_id, emp_name, department, salary)
        VALUES (p_id, p_name, p_dept, p_salary);

    ELSEIF operation = 'DISPLAY' THEN

        SELECT * FROM employee;

    ELSEIF operation = 'DELETE' THEN

        DELETE FROM employee
        WHERE emp_id = p_id;

    END IF;

END $$

DELIMITER ;

CALL employee_operations('INSERT', 7, 'Mani', 'IT', 35000);
CALL employee_operations('DISPLAY', NULL, NULL, NULL, NULL);
CALL employee_operations('DELETE', 7, NULL, NULL, NULL);
SELECT * FROM employee;