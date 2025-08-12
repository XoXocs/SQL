WITH CustomerOrderCount AS (
    SELECT
        c.name,
        COUNT(o.id) AS num_orders
    FROM Customers AS c
    LEFT JOIN Orders AS o ON c.id = o.customerId
    GROUP BY c.name
)
SELECT
    name,
    num_orders,
    RANK() OVER (ORDER BY num_orders DESC) as customer_rank
FROM CustomerOrderCount;