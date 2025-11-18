-- Show all departments
SELECT * FROM department;

-- Show all employees (quick check)
SELECT * FROM employee;

-- Only names and emails
SELECT emp_id, first_name, last_name, email FROM employee;

-- Full name concatenated (MySQL)
SELECT emp_id, CONCAT(first_name, ' ', last_name) AS full_name, email FROM employee;

-- Full name concatenated (SQLite uses ||)
SELECT emp_id, first_name || ' ' || last_name AS full_name, email FROM employee;

-- Employees in department 1 (by id)
SELECT * FROM employee WHERE dept_id = 1;

-- Employees with salary greater than 40000
SELECT emp_id, first_name, last_name, salary FROM employee WHERE salary > 40000;

-- Employees in dept 1 AND salary > 40000
SELECT * FROM employee WHERE dept_id = 1 AND salary > 40000;

-- Employees in dept 1 OR dept 2
SELECT * FROM employee WHERE dept_id = 1 OR dept_id = 2;

-- Emails that contain 'example.com'
SELECT emp_id, first_name, last_name, email FROM employee WHERE email LIKE '%example.com';

-- First name starts with 'A'
SELECT * FROM employee WHERE first_name LIKE 'A%';

-- Salary between 30000 and 60000 (inclusive)
SELECT emp_id, first_name, last_name, salary FROM employee WHERE salary BETWEEN 30000 AND 60000;

-- Sort by salary descending (highest first)
SELECT emp_id, first_name, last_name, salary FROM employee ORDER BY salary DESC;

-- Sort by dept_id asc, then salary desc
SELECT * FROM employee ORDER BY dept_id ASC, salary DESC;

-- Show only first 5 rows
SELECT * FROM employee ORDER BY emp_id LIMIT 5;

-- Show rows 6-10 (page 2 with page size 5)
SELECT * FROM employee ORDER BY emp_id LIMIT 5 OFFSET 5;


-- INNER JOIN: get employees with their department name (MySQL & SQLite)
SELECT e.emp_id, e.first_name || ' ' || e.last_name AS full_name, d.name AS dept_name, e.salary, e.email
FROM employee e
JOIN department d ON e.dept_id = d.dept_id
ORDER BY d.name, e.last_name;

-- In MySQL use CONCAT for full_name
SELECT e.emp_id, CONCAT(e.first_name, ' ', e.last_name) AS full_name, d.name AS dept_name, e.salary, e.email
FROM employee e
JOIN department d ON e.dept_id = d.dept_id
ORDER BY d.name, e.last_name;

-- Average salary per department
SELECT d.name AS department, COUNT(e.emp_id) AS num_employees, AVG(e.salary) AS avg_salary
FROM department d
LEFT JOIN employee e ON d.dept_id = e.dept_id
GROUP BY d.name
ORDER BY avg_salary DESC;

-- Count employees with email domain example.com
SELECT COUNT(*) AS cnt_example_email FROM employee WHERE email LIKE '%@example.com';






