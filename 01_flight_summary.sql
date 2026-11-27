SELECT
    COUNT(*) AS Total_Flights,
    SUM(CAST(ArrDel15 AS INTEGER)) AS Delayed_Flights,
    SUM(CAST(Cancelled AS INTEGER)) AS Cancelled_Flights,
    ROUND(
        100.0 * SUM(CAST(ArrDel15 AS INTEGER)) /
        NULLIF(COUNT(NULLIF(TRIM(ArrDel15), '')), 0),
        1
    ) AS Delay_Rate
FROM Flights_clean;