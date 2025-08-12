SELECT
    customer_id,
    EXTRACT(YEAR FROM order_date) AS order_year,
    SUM(total_amount) AS total_sales
FROM Orders
GROUP BY customer_id, order_year
ORDER BY customer_id, order_year;