SELECT
    SUM(CAST(CarrierDelay AS REAL)) AS Carrier_Delay,
    SUM(CAST(WeatherDelay AS REAL)) AS Weather_Delay,
    SUM(CAST(NASDelay AS REAL)) AS Air_Traffic_Delay,
    SUM(CAST(SecurityDelay AS REAL)) AS Security_Delay,
    SUM(CAST(LateAircraftDelay AS REAL)) AS Late_Aircraft_Delay
FROM Flights_clean;