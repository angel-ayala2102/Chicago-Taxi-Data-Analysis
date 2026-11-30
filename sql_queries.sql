-- Zuber | Chicago taxi data analysis
-- PostgreSQL. Original queries from the academic project.
-- Requires the original relational database (trips, cabs, neighborhoods,
-- weather_records). The supplied CSVs are query results, not the raw database.

-- 1. Trips by taxi company, November 15–16, 2017.
SELECT cabs.company_name, COUNT(subq.trip_id) AS trips_amount
FROM (
    SELECT cab_id, trip_id
    FROM trips
    WHERE start_ts::DATE BETWEEN '2017-11-15' AND '2017-11-16'
) AS subq INNER JOIN cabs ON cabs.cab_id = subq.cab_id
GROUP BY cabs.company_name
ORDER BY trips_amount DESC;

-- 2. Companies containing Yellow or Blue, November 1–7.
SELECT cabs.company_name AS company_name, COUNT(subq.trip_id) AS trips_amount
FROM (
    SELECT cab_id, trip_id
    FROM trips
    WHERE start_ts::DATE BETWEEN '2017-11-01' AND '2017-11-07'
) AS subq INNER JOIN cabs ON subq.cab_id = cabs.cab_id
WHERE (cabs.company_name LIKE '%Yellow%' OR cabs.company_name LIKE '%Blue%')
GROUP BY cabs.company_name;

-- 3. Flash Cab, Taxi Affiliation Services and other companies.
SELECT CASE
    WHEN cabs.company_name LIKE '%Flash Cab%' THEN 'Flash Cab'
    WHEN cabs.company_name LIKE '%Taxi Affiliation Services%' THEN 'Taxi Affiliation Services'
    ELSE 'Other'
END AS company, COUNT(subq.trip_id) AS trips_amount
FROM (
    SELECT cab_id, start_ts, trip_id
    FROM trips
    WHERE start_ts::DATE BETWEEN '2017-11-01' AND '2017-11-07'
) AS subq INNER JOIN cabs ON subq.cab_id = cabs.cab_id
GROUP BY company
ORDER BY trips_amount DESC;

-- 4. Neighborhood IDs.
SELECT name, neighborhood_id
FROM neighborhoods
WHERE name IN ('O''Hare', 'Loop');

-- 5. Classify hourly weather conditions.
SELECT ts AS date_and_time, CASE
    WHEN description LIKE '%rain%' THEN 'Bad'
    WHEN description LIKE '%storm%' THEN 'Bad'
    ELSE 'Good'
END AS weather_conditions
FROM weather_records;

-- 6. Saturday trips from Loop to O'Hare, with observed weather.
SELECT subq.start_ts AS start_ts, CASE
    WHEN weather_records.description LIKE '%rain%' THEN 'Bad'
    WHEN weather_records.description LIKE '%storm%' THEN 'Bad'
    ELSE 'Good'
END AS weather_conditions, subq.duration_seconds AS duration_seconds
FROM (
    SELECT trip_id, pickup_location_id, dropoff_location_id, start_ts, duration_seconds
    FROM trips
    WHERE pickup_location_id = 50 AND dropoff_location_id = 63
        AND EXTRACT(DOW FROM start_ts) = 6
) AS subq INNER JOIN weather_records ON weather_records.ts = subq.start_ts
ORDER BY subq.trip_id;
