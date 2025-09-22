CREATE TEMPORARY TABLE dept_avg_salary AS
SELECT
    department_id,
    AVG(salary) AS avg_salary
FROM employees
GROUP BY department_id;


SELECT
    e.employee_id,
    e.name,
    e.department_id,
    e.salary,
    d.avg_salary
FROM employees e
JOIN dept_avg_salary d ON e.department_id = d.department_id
WHERE e.salary > d.avg_salary;


DROP TEMPORARY TABLE dept_avg_salary;