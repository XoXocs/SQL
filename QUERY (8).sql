SELECT
    record_date,
    temperature,
    AVG(temperature) OVER (
        ORDER BY record_date
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) as moving_avg
FROM Weather;