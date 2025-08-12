DELETE o
FROM Orders AS o
INNER JOIN Customers AS c ON o.customerId = c.id
WHERE c.name = 'John Doe';