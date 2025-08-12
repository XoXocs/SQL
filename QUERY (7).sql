SELECT
    product,
    SUM(CASE WHEN month = 'Jan' THEN total_sales ELSE 0 END) AS Jan_Sales,
    SUM(CASE WHEN month = 'Feb' THEN total_sales ELSE 0 END) AS Feb_Sales,
    SUM(CASE WHEN month = 'Mar' THEN total_sales ELSE 0 END) AS Mar_Sales
FROM Sales
GROUP BY product;