-- ============================================================
-- RAILWAY TRANSPORTATION STATION ANALYSIS
-- Author: Samuel Iyanuoluwa
-- Goal: Analyze peak commuter traffic, delays, and capacity
-- ============================================================

-- 1. Identify Peak Commuter Hours by Total Passengers
SELECT 
    EXTRACT(HOUR FROM departure_time) AS hour_of_day,
    COUNT(ticket_id) AS total_passengers,
    ROUND(AVG(fare_amount), 2) AS avg_fare
FROM train_trips
GROUP BY hour_of_day
ORDER BY total_passengers DESC;

-- 2. Top 5 Most Congested Railway Stations
SELECT 
    station_name,
    COUNT(trip_id) AS total_departures,
    ROUND(AVG(delay_minutes), 2) AS avg_delay_minutes
FROM station_schedules
GROUP BY station_name
HAVING AVG(delay_minutes) > 5
ORDER BY avg_delay_minutes DESC
LIMIT 5;

-- 3. Route Performance & On-Time Rate Calculation
SELECT 
    route_name,
    COUNT(*) AS total_trips,
    SUM(CASE WHEN delay_minutes <= 3 THEN 1 ELSE 0 END) AS on_time_trips,
    ROUND(
        (SUM(CASE WHEN delay_minutes <= 3 THEN 1 ELSE 0 END)::NUMERIC / COUNT(*)) * 100, 
        2
    ) AS on_time_percentage
FROM train_trips
GROUP BY route_name
ORDER BY on_time_percentage ASC;
