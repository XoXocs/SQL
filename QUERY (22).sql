SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    COUNT(*) AS total_orders
FROM Orders
GROUP BY order_year, order_month
ORDER BY total_orders DESC
LIMIT 3;