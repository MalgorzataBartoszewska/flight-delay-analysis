SELECT
    Origin AS Airport,
    COUNT(*) AS Total_Flights,
    SUM(CAST(ArrDel15 AS INTEGER)) AS Delayed_Flights,
    ROUND(
        100.0 * SUM(CAST(ArrDel15 AS INTEGER)) /
        NULLIF(COUNT(NULLIF(TRIM(ArrDel15), '')), 0),
        2
    ) AS Delay_Rate
FROM Flights_clean
GROUP BY Origin
HAVING COUNT(*) >= 1000
ORDER BY Delay_Rate DESC
LIMIT 10;D