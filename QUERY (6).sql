SELECT product, 'Jan' as month, Jan_Sales AS total_sales FROM Sales
UNION ALL
SELECT product, 'Feb' as month, Feb_Sales AS total_sales FROM Sales
UNION ALL
SELECT product, 'Mar' as month, Mar_Sales AS total_sales FROM Sales;