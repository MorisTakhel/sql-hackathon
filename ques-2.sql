CREATE TEMPORARY TABLE avg_salaries AS
SELECT
    department_id,
    AVG(salary) AS avg_salary
FROM employees
GROUP BY department_id;


CREATE TEMPORARY TABLE max_avg_salary AS
SELECT
    MAX(avg_salary) AS highest_avg_salary
FROM avg_salaries;

SELECT
    a.department_id,
    a.avg_salary
FROM avg_salaries a
JOIN max_avg_salary m ON a.avg_salary = m.highest_avg_salary;


DROP TEMPORARY TABLE avg_salaries;
DROP TEMPORARY TABLE max_avg_salary;