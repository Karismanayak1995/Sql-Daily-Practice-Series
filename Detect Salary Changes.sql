--2.Detect Salary Changes
--Q.Find employees whose salary increased by more than 20% compared to their previous salary.

CREATE TABLE salary_history_26_07 (
    emp_id INT,
    emp_name VARCHAR(50),
    salary NUMERIC(10,2),
    effective_date DATE
);

INSERT INTO salary_history_26_07 VALUES
-- Employee 101
(101,'Alice',50000,'2023-01-01'),
(101,'Alice',55000,'2023-07-01'),
(101,'Alice',70000,'2024-01-01'),

-- Employee 102
(102,'Bob',60000,'2023-01-01'),
(102,'Bob',65000,'2023-06-01'),
(102,'Bob',66000,'2024-01-01'),

-- Employee 103
(103,'Charlie',45000,'2023-01-01'),
(103,'Charlie',54000,'2023-10-01'),
(103,'Charlie',65000,'2024-03-01'),

-- Employee 104
(104,'David',80000,'2023-01-01'),
(104,'David',80000,'2024-01-01'),

-- Employee 105
(105,'Eva',40000,'2023-01-01'),
(105,'Eva',50000,'2023-05-01'),
(105,'Eva',55000,'2024-02-01');

SELECT * FROM salary_history_26_07;

WITH salary_cte AS(
	SELECT emp_id,
	     emp_name,
	     salary AS current_salary,
	     LAG(salary) OVER (PARTITION BY emp_id ORDER BY effective_date) AS previous_salary
    FROM salary_history_26_07
    
	)
SELECT emp_id,
	previous_salary,
    current_salary,
    ROUND((current_salary - previous_salary)*100.0/previous_salary,0) AS increase_pct
FROM salary_cte
WHERE previous_salary IS NOT NULL 
AND ROUND((current_salary - previous_salary)*100.0/previous_salary,0) > 20
ORDER BY emp_id