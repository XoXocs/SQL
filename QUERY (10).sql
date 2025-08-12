WITH RankedSalaries AS (
    SELECT
        e.name AS Employee,
        e.salary,
        d.name AS Department,
        DENSE_RANK() OVER(PARTITION BY e.departmentId ORDER BY e.salary DESC) as rank_num
    FROM Employee AS e
    INNER JOIN Department AS d ON e.departmentId = d.id
)
SELECT Department, Employee, salary
FROM RankedSalaries
WHERE rank_num <= 3;