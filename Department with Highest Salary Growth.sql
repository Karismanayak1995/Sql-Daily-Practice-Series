--Department with Highest Salary Growth

--Q.Which department has the highest average employee salary increase (%)?

CREATE TABLE employee_salary_28_07 (
    emp_id INT,
    emp_name VARCHAR(50),
    dept_id INT,
    dept_name VARCHAR(30),
    salary NUMERIC(10,2),
    salary_year INT
);

INSERT INTO employee_salary_28_07 VALUES

-- IT Department
(101,'Alice',10,'IT',50000,2023),
(101,'Alice',10,'IT',60000,2024),

(102,'Bob',10,'IT',55000,2023),
(102,'Bob',10,'IT',70000,2024),

(103,'Charlie',10,'IT',65000,2023),
(103,'Charlie',10,'IT',75000,2024),

-- HR Department
(201,'David',20,'HR',40000,2023),
(201,'David',20,'HR',44000,2024),

(202,'Eva',20,'HR',42000,2023),
(202,'Eva',20,'HR',47000,2024),

(203,'Frank',20,'HR',45000,2023),
(203,'Frank',20,'HR',50000,2024),

-- Finance Department
(301,'Grace',30,'Finance',70000,2023),
(301,'Grace',30,'Finance',82000,2024),

(302,'Henry',30,'Finance',68000,2023),
(302,'Henry',30,'Finance',76000,2024),

(303,'Ivy',30,'Finance',72000,2023),
(303,'Ivy',30,'Finance',85000,2024),

-- Sales Department
(401,'Jack',40,'Sales',35000,2023),
(401,'Jack',40,'Sales',50000,2024),

(402,'Kate',40,'Sales',38000,2023),
(402,'Kate',40,'Sales',52000,2024),

(403,'Leo',40,'Sales',42000,2023),
(403,'Leo',40,'Sales',60000,2024);

SELECT * FROM employee_salary_28_07;

WITH previous_sal AS (
SELECT emp_id,
    emp_name ,
    dept_id ,
    dept_name ,
    salary ,
	salary_year,
	LAG(salary) OVER (PARTITION BY emp_id,dept_id ORDER BY salary_year) AS pre_salary
FROM employee_salary_28_07
	)
	,sal_growth AS (
		SELECT * ,
		   ROUND((salary - pre_salary)*100/pre_salary ,0) AS salary_growth
		FROM previous_sal
		WHERE pre_salary IS NOT NULL
	
	)
 SELECT dept_id,
 dept_name,
 ROUND(AVG(salary_growth),2) AS avg_sal_growth
 FROM sal_growth 
 GROUP BY dept_id,dept_name
 ORDER BY avg_sal_growth DESC
 LIMIT 1