WITH RECURSIVE NumberSeries AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM NumberSeries WHERE n < (SELECT MAX(id) FROM Employees)
)
SELECT n AS MissingID
FROM NumberSeries
WHERE n NOT IN (SELECT id FROM Employees);