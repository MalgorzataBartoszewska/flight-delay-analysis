SELECT
    Reporting_Airline AS Airline,
    COUNT(*) AS Total_Flights,
    SUM(CAST(Cancelled AS INTEGER)) AS Cancelled_Flights,
    ROUND(
        100.0 * SUM(CAST(Cancelled AS INTEGER)) / COUNT(*),
        2
    ) AS Cancellation_Rate
FROM Flights_clean
GROUP BY Reporting_Airline
ORDER BY Cancellation_Rate DESC;