SELECT
    date,
    amount,
    SUM(amount) OVER (ORDER BY date) as cumulative_sum
FROM Sales
ORDER BY date;