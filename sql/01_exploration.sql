--1. How many flights are in the dataset
SELECT COUNT (*) FROM bookings.flights;
-- There are 21758 flights in the dataset

--2. What is the range of the data. Means that time frame which covers dataset 
SELECT
    MAX(scheduled_departure) AS end_date,
    MIN(scheduled_departure) AS start_date
FROM bookings.flights;
-- Dataset covers 3 month from 01-10-2025 to 30-01-2026

--3. How many unique airports exist?
SELECT DISTINCT
    COUNT(airport_code)
FROM airports;
-- There are 5501 unique airports in the dataset

--4. How many unique aircraft models?
SELECT DISTINCT
    COUNT(model)
FROM airplanes;
-- There are 10 aircraft models in the dataset

--5. What are the most common departure airports?
SELECT departure_airport,
    COUNT(*) AS flight_count
FROM flight
    GROUP BY departure_airport
    ORDER BY flight_count DESC LIMIT 1;
-- We can also use window function RANK()
SELECT departure_airport,
    COUNT(*) as flight_count,
    RANK() OVER(ORDER BY COUNT(*) DESC) AS rank
    FROM routes
    GROUP BY departure_airport;

--6. What are the most common arrival airports?
SELECT arrival_airport,
    COUNT(*) AS flight_count,
    RANK() OVER(ORDER BY COUNT(*) DESC) AS rank
    FROM routes
    GROUP BY arrival_airport;

--7. Check for missing flights
SELECT flight_id,
    FROM flights
    WHERE status IS NULL;
