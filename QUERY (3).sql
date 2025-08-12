SELECT E1.name AS Employee, E2.name AS Manager
FROM Employee AS E1
LEFT JOIN Employee AS E2
ON E1.managerId = E2.id;