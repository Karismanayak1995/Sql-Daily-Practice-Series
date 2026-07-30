--Q.Find the department with the highest average salary growth from 2023 to 2024.
SELECT * FROM employee_salary_28_07;

WITH dept_avg AS (
    SELECT
        dept_id,
        dept_name,
        AVG(CASE WHEN salary_year = 2023 THEN salary END) AS avg_2023,
        AVG(CASE WHEN salary_year = 2024 THEN salary END) AS avg_2024
    FROM employee_salary_28_07
    GROUP BY dept_id, dept_name
)
SELECT
    dept_id,
    dept_name,
    ROUND(avg_2023,2) AS avg_salary_2023,
    ROUND(avg_2024,2) AS avg_salary_2024,
    ROUND(avg_2024 - avg_2023,2) AS salary_growth
FROM dept_avg
ORDER BY salary_growth DESC
LIMIT 1;