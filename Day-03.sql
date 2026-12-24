
-- =====================================================
-- 30 Days SQL Interview Practice Challenge
-- Day 03: SQL Joins (Part 1)
-- Questions: Q069 - Q082
-- Database: MySQL
-- =====================================================

USE sql_interview_practice;

-- Departments Table Setup

CREATE TABLE IF NOT EXISTS Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL UNIQUE,
    location VARCHAR(50)
);

-- Execute the INSERT only once on an empty table.

INSERT INTO Departments VALUES
(101, 'IT', 'Bangalore'),
(102, 'HR', 'Mumbai'),
(103, 'Finance', 'Pune'),
(104, 'Marketing', 'Hyderabad'),
(105, 'Sales', 'Delhi'),
(106, 'Operations', 'Chennai');


-- Q069: Display employee name, department name
-- and department location using INNER JOIN.

SELECT e.name, d.department_name, d.location
FROM Employees e
INNER JOIN Departments d
ON e.department = d.department_name;


-- Q070: Display employee name, salary, department name
-- and location for employees earning more than 60000.

SELECT e.name, e.salary, d.department_name, d.location
FROM Employees e
INNER JOIN Departments d
ON e.department = d.department_name
WHERE e.salary > 60000;


-- Q071: Display employees working in departments located
-- in Bangalore with at least 5 years of experience.
-- Sort by salary in descending order.

SELECT e.name, e.salary, e.experience,
       d.department_name, d.location
FROM Employees e
INNER JOIN Departments d
ON e.department = d.department_name
WHERE d.location = 'Bangalore'
AND e.experience >= 5
ORDER BY e.salary DESC;


-- Q072: Display department name, location,
-- employee count and average salary.
-- Sort by employee count in descending order.

SELECT d.department_name, d.location,
       COUNT(*) AS employee_count,
       AVG(e.salary) AS average_salary
FROM Employees e
INNER JOIN Departments d
ON e.department = d.department_name
GROUP BY d.department_name, d.location
ORDER BY employee_count DESC;


-- Q073: Display department name, location,
-- employee count and total salary for departments
-- having at least 2 employees and total salary > 100000.
-- Sort by total salary in descending order.

SELECT d.department_name, d.location,
       COUNT(*) AS employee_count,
       SUM(e.salary) AS total_salary
FROM Employees e
INNER JOIN Departments d
ON e.department = d.department_name
GROUP BY d.department_name, d.location
HAVING COUNT(*) >= 2
AND SUM(e.salary) > 100000
ORDER BY total_salary DESC;


-- Q074: Consider employees with at least 3 years
-- of experience. Display department name, location,
-- employee count and average salary for departments
-- having at least 2 eligible employees
-- and average salary greater than 50000.

SELECT d.department_name, d.location,
       COUNT(*) AS employee_count,
       AVG(e.salary) AS average_salary
FROM Employees e
INNER JOIN Departments d
ON e.department = d.department_name
WHERE e.experience >= 3
GROUP BY d.department_name, d.location
HAVING COUNT(*) >= 2
AND AVG(e.salary) > 50000
ORDER BY average_salary DESC;


-- Q075: Display department name, location and total
-- salary for departments with total salary > 120000.

SELECT d.department_name, d.location,
       SUM(e.salary) AS total_salary
FROM Employees e
INNER JOIN Departments d
ON e.department = d.department_name
GROUP BY d.department_name, d.location
HAVING SUM(e.salary) > 120000;


-- Q076: Display department name and employee count
-- for departments having more than 2 employees.

SELECT d.department_name,
       COUNT(*) AS employee_count
FROM Employees e
INNER JOIN Departments d
ON e.department = d.department_name
GROUP BY d.department_name
HAVING COUNT(*) > 2;


-- Q077: Display department name and average salary
-- for departments with average salary > 55000.

SELECT d.department_name,
       AVG(e.salary) AS average_salary
FROM Employees e
INNER JOIN Departments d
ON e.department = d.department_name
GROUP BY d.department_name
HAVING AVG(e.salary) > 55000;


-- Q078: Display all department names and employee
-- names, including departments without employees.

SELECT d.department_name, e.name
FROM Departments d
LEFT JOIN Employees e
ON d.department_name = e.department;


-- Q079: Display departments without employees.
-- Concept: Anti Join using LEFT JOIN.

SELECT d.department_name
FROM Departments d
LEFT JOIN Employees e
ON d.department_name = e.department
WHERE e.employee_id IS NULL;


-- Q080: Display all department names and employee
-- counts, including departments with zero employees.

SELECT d.department_name,
       COUNT(e.employee_id) AS employee_count
FROM Departments d
LEFT JOIN Employees e
ON d.department_name = e.department
GROUP BY d.department_name;


-- Q081: Display all department names and total salary.
-- Retain NULL for departments without employees.

SELECT d.department_name,
       SUM(e.salary) AS total_salary
FROM Departments d
LEFT JOIN Employees e
ON d.department_name = e.department
GROUP BY d.department_name;


-- Q082: Display all department names and total salary.
-- Replace NULL total salaries with zero.

SELECT d.department_name,
       COALESCE(SUM(e.salary), 0) AS total_salary
FROM Departments d
LEFT JOIN Employees e
ON d.department_name = e.department
GROUP BY d.department_name;


-- =====================================================
-- Interview Notes
-- =====================================================

-- INNER JOIN returns matching records from both tables.

-- LEFT JOIN returns all records from the left table
-- and matching records from the right table.

-- WHERE filters individual rows before grouping.

-- HAVING filters groups after grouping.

-- COUNT(*) counts all rows.

-- COUNT(column_name) ignores NULL values.

-- SUM() and AVG() return NULL when there are
-- no non-NULL values to aggregate.

-- COALESCE() returns the first non-NULL expression.

-- =====================================================
-- Day 03 Progress: 14/34 Questions
-- Overall Progress: 82/1000 Questions (8.2%)
-- Next Question: Q083
-- =====================================================
