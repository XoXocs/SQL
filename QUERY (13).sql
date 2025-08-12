SELECT name, salary, department_id
FROM Employees
WHERE (salary, department_id) IN (
    SELECT salary, department_id
    FROM Employees
    GROUP BY salary, department_id
    HAVING COUNT(*) > 1
);