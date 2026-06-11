-- Now we will do airport and route analysis
--1. Which airports serve the most destinations?
SELECT r.departure_airport, COUNT(DISTINCT r.arrival_airport) destination_count
    FROM routes r
    GROUP BY r.departure_airport
    ORDER BY destination_count DESC
    LIMIT 1;
-- Or we can also practice using JOIN tables to provide the airport name,
-- instead only provide the code
SELECT ap.airport_name, r.departure_airport, COUNT(DISTINCT r.arrival_airport) destination_count
    FROM airports_data ap
    INNER JOIN routes r
    ON ap.airport_code = r.departure_airport
    GROUP BY ap.airport_name, r.departure_airport
    ORDER BY destination_count DESC LIMIT 10;
-- Or even use the RANK()
SELECT r.departure_airport, COUNT(DISTINCT r.arrival_airport) destination_count,
    RANK() 
    OVER(ORDER BY COUNT(DISTINCT r.arrival_airport) DESC) AS rank
    FROM routes r
    GROUP BY r.departure_airport;

--2. Which airports receive the most flights from the origins?
SELECT r.arrival_airport, COUNT(DISTINCT r.departure_airport) origin_count
    FROM routes r
    GROUP BY r.arrival_airport
    ORDER BY origin_count DESC
    LIMIT 1;
-- Using JOIN tables
SELECT ap.airport_name, r.arrival_airport, COUNT(DISTINCT r.departure_airport) origin_count
    FROM airports_data ap
    INNER JOIN routes r
    ON ap.airport_code = r.arrival_airport
    GROUP BY ap.airport_code, r.arrival_airport
    ORDER BY origin_count DESC LIMIT 10;

SELECT r.arrival_airport, COUNT(DISTINCT r.departure_airport) origin_count,
    RANK() 
    OVER(ORDER BY COUNT(DISTINCT r.departure_airport) DESC) AS rank
    FROM routes r
    GROUP BY r.arrival_airport;

--3. Top 10 most popular routes
SELECT r.departure_airport, r.arrival_airport,
    COUNT(*) AS flight_count FROM flights f
    INNER JOIN routes r
    ON f.route_no = r.route_no
    GROUP BY r.departure_airport, r.arrival_airport
    ORDER BY flight_count DESC LIMIT 10;
