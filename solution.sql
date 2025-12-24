
-- 1
CREATE DATABASE company_db;

-- 2
CREATE TABLE employees(
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    manager_id INT,
    city VARCHAR(30)
);

-- 3
INSERT INTO employees(emp_name, department, salary, manager_id, city)
VALUES("Noor", "HR", 50000, 3, "Beirut"),
      ("Hassan", "IT", 60000, 4, "Baalback"),
      ("Hady", "HR", 70000, NULL, "Beirut"),
      ("Ali", "IT", 80000, NULL, "Tripoli"),
      ("Mouhammad", "Sales", 45000, 6, "Saida"),
      ("Zayn", "Sales", 65000, NULL, "Beqaa");

-- a
SELECT DISTINCT department
FROM employees;

-- b
SELECT emp_name, salary
FROM employees
WHERE salary > 50000 
AND department = "IT" OR department = "HR";

-- c
SELECT emp_name
FROM employees
WHERE emp_name LIKE "H%";

-- d
SELECT emp_name, salary
FROM employees
ORDER BY salary DESC
LIMIT 3;

-- e
SELECT department, SUM(salary) AS total_salary_paid
FROM employees 
GROUP BY department;

-- f
SELECT department, SUM(salary) AS total_salary_paid
FROM employees 
GROUP BY department WITH ROLLUP;

-- g
SELECT emp_name
FROM employees
WHERE city = "Beirut"
UNION
SELECT emp_name
FROM employees
WHERE city = "Beqaa";

-- h
SELECT e1.emp_name, e2.emp_name
FROM employees as e1 
INNER JOIN employees as e2
ON e2.emp_id = e1.manager_id;

-- i
SELECT emp_name 
FROM employees 
WHERE salary > (SELECT AVG(salary) FROM employees);

-- j
CREATE VIEW IT_Employee AS
SELECT emp_name, department, salary
FROM employees
WHERE department = "IT";

-- k
SELECT * 
FROM it_employee;

-- l
DELIMITER $
CREATE PROCEDURE GetAllEmployees()
BEGIN
	SELECT * FROM employees;
END$
DELIMITER ;

-- m
DELIMITER $
CREATE PROCEDURE GetEmployeesByDepartment(IN department_name VARCHAR(10))
BEGIN
	SELECT emp_name
    FROM employees
    WHERE department = department_name;
END$
DELIMITER ;

-- n
DELIMITER $
CREATE PROCEDURE GetEmployeesBySalary(IN salary_amount INT)
BEGIN
	SELECT emp_name
    FROM employees
    WHERE salary > salary_amount;
END$
DELIMITER ;
