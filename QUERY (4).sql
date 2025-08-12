SELECT name, hire_date
FROM Employees
WHERE hire_date IN (
    SELECT hire_date
    FROM Employees
    GROUP BY hire_date
    HAVING COUNT(*) > 1
);