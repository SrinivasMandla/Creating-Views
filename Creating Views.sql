CREATE DATABASE company_it;
use company_it; 

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    hire_date DATE
);

INSERT INTO employees VALUES
(1, 'Amit Kumar', 'HR', 50000, '2021-05-12'),
(2, 'Priya Sharma', 'Finance', 65000, '2020-11-23'),
(3, 'Rahul Verma', 'IT', 75000, '2022-02-14'),
(4, 'Sneha Rao', 'IT', 80000, '2019-09-09'),
(5, 'Vikram Singh', 'Finance', 60000, '2021-07-30');

--create views

CREATE VIEW it_employees AS
SELECT emp_id, name, salary
FROM employees
WHERE department = 'IT';

--Aggregate View (average salary by department)

CREATE VIEW dept_avg_salary AS
SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department;

--Security View (hide salary info)

CREATE VIEW public_employee_info AS
SELECT emp_id, name, department, hire_date
FROM employees;

--Using the Views

-- Fetch all IT employees
SELECT * FROM it_employees;

-- Get department-wise average salary
SELECT * FROM dept_avg_salary;

-- Show limited employee info for public access
SELECT * FROM public_employee_info;
