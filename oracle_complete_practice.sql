/*****************************************************
 Oracle Database Complete Practice File
 Author: Shivani Padhariya
 Purpose: Hands-on practice for Oracle SQL fundamentals
 Database Schema: HR_SCHEMA
*****************************************************/

-- ===============================
-- 1. Table Creation
-- ===============================

-- Employees table
CREATE TABLE employees (
    emp_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR2(100),
    email VARCHAR2(100) UNIQUE,
    department VARCHAR2(50),
    salary NUMBER,
    joining_date DATE
);

-- Departments table
CREATE TABLE departments (
    dept_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dept_name VARCHAR2(50) UNIQUE
);

-- ===============================
-- 2. Insert Sample Data
-- ===============================

INSERT INTO departments (dept_name) VALUES ('IT');
INSERT INTO departments (dept_name) VALUES ('HR');
INSERT INTO departments (dept_name) VALUES ('Sales');

INSERT INTO employees (name, email, department, salary, joining_date)
VALUES ('Amit Sharma', 'amit@gmail.com', 'IT', 60000, DATE '2022-01-15');

INSERT INTO employees (name, email, department, salary, joining_date)
VALUES ('Neha Patel', 'neha@gmail.com', 'HR', 45000, DATE '2021-07-10');

INSERT INTO employees (name, email, department, salary, joining_date)
VALUES ('Rahul Mehta', 'rahul@gmail.com', 'Sales', 55000, DATE '2023-03-01');

INSERT INTO employees (name, email, department, salary, joining_date)
VALUES ('Priya Singh', 'priya@gmail.com', 'IT', 70000, DATE '2020-11-25');

COMMIT;

-- ===============================
-- 3. Basic SELECT Queries
-- ===============================

SELECT * FROM employees;
SELECT name, salary FROM employees;

-- ===============================
-- 4. UPDATE and DELETE
-- ===============================

-- Increase Amit salary
UPDATE employees
SET salary = salary + 5000
WHERE name = 'Amit Sharma';

-- Delete Neha record
DELETE FROM employees
WHERE name = 'Neha Patel';

COMMIT;

-- ===============================
-- 5. Filtering and Sorting
-- ===============================

SELECT * FROM employees WHERE salary > 55000;
SELECT * FROM employees WHERE department = 'IT';
SELECT * FROM employees ORDER BY salary DESC;

-- ===============================
-- 6. Joins
-- ===============================

-- Add department id column
ALTER TABLE employees ADD dept_id NUMBER;

-- Assign department ids
UPDATE employees SET dept_id = 1 WHERE department = 'IT';
UPDATE employees SET dept_id = 2 WHERE department = 'HR';
UPDATE employees SET dept_id = 3 WHERE department = 'Sales';

COMMIT;

-- INNER JOIN
SELECT e.name, e.salary, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;

-- LEFT JOIN
SELECT e.name, d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id;

-- ===============================
-- 7. Group By and Functions
-- ===============================

SELECT department, COUNT(*) AS total_employees
FROM employees
GROUP BY department;

SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department;

SELECT MAX(salary) AS highest_salary FROM employees;
SELECT MIN(salary) AS lowest_salary FROM employees;

-- ===============================
-- 8. Subqueries
-- ===============================

SELECT name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

SELECT *
FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

-- ===============================
-- 9. Index Example
-- ===============================

CREATE INDEX idx_department_oracle ON employees(department);

-- ===============================
-- 10. Transactions
-- ===============================

SAVEPOINT before_update;

UPDATE employees SET salary = salary + 3000 WHERE department = 'IT';

-- Rollback example
ROLLBACK TO before_update;

-- Commit example
UPDATE employees SET salary = salary + 2000 WHERE department = 'Sales';
COMMIT;

-- ===============================
-- End of Oracle Practice File
-- ===============================
