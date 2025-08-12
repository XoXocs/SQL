WITH RecentHires AS (
    SELECT salary
    FROM Employee
    WHERE hire_date > '2020-01-01'
)
SELECT AVG(salary)
FROM RecentHires;