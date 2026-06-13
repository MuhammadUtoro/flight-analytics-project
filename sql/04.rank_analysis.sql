--We'll observe the top/bottom-N analysis, from the dataset 
--1. Rank airports by by number of volumes
WITH dep AS(
    SELECT r.departure_airport AS airport,
    COUNT(f.flight_id) AS departs
    FROM routes r INNER JOIN flights f
    ON r.route_no = f.route_no
    GROUP BY r.departure_airport
),
arr AS(
    SELECT r.arrival_airport AS airport,
    COUNT(f.flight_id) AS arrivals
    FROM routes r INNER JOIN flights f
    ON r.route_no = f.route_no
    GROUP BY r.arrival_airport
),
airport_traffic AS(
    SELECT
    COALESCE(dep.airport, arr.airport) AS airport,
    COALESCE(departs, 0) AS departures,
    COALESCE(arrivals, 0) AS arrivals,
    COALESCE(departs, 0) + COALESCE(arrivals, 0) AS total_traffic
    FROM dep FULL OUTER JOIN arr ON dep.airport = arr.airport
)
SELECT
    airport,
    departures,
    arrivals,
    total_traffic,
    RANK() OVER(ORDER BY total_traffic DESC) AS traffic_rank
    FROM airport_traffic;

--2. Rank routes by the number of flights
SELECT r.route_no,
    COUNT(f.flight_id) AS flight_count,
    RANK() OVER(ORDER BY COUNT(f.flight_id) DESC) AS route_rank
    FROM routes r LEFT JOIN flights f
    ON r.route_no = f.route_no
    GROUP BY r.route_no;

--3. Rank aircraft by number of flights
SELECT a.airplane_code,
    COUNT(f.flight_id) AS flight_count,
    RANK() OVER(ORDER BY COUNT(f.flight_id) DESC) AS aircraft_rank
    FROM airplanes_data a LEFT JOIN routes r ON a.airplane_code = r.airplane_code
    LEFT JOIN flights f ON r.route_no = f.route_no
    GROUP BY a.airplane_code;

--4 Show top 3 airport using rank (I assume rank by volumes)
WITH dep AS(
    SELECT r.departure_airport AS airport,
    COUNT(f.flight_id) AS departs
    FROM routes r INNER JOIN flights f
    ON r.route_no = f.route_no
    GROUP BY r.departure_airport
),
arr AS(
    SELECT r.arrival_airport AS airport,
    COUNT(f.flight_id) AS arrivals
    FROM routes r INNER JOIN flights f
    ON r.route_no = f.route_no
    GROUP BY r.arrival_airport
),
airport_traffic AS(
    SELECT
    COALESCE(dep.airport, arr.airport) AS airport,
    COALESCE(departs, 0) AS departures,
    COALESCE(arrivals, 0) AS arrivals,
    COALESCE(departs, 0) + COALESCE(arrivals, 0) AS total_traffic
    FROM dep FULL OUTER JOIN arr ON dep.airport = arr.airport
),
ranked AS (
SELECT
    airport,
    departures,
    arrivals,
    total_traffic,
    RANK() OVER(ORDER BY total_traffic DESC) AS traffic_rank
    FROM airport_traffic
)
SELECT * FROM ranked
    WHERE traffic_rank <= 3;

--5. Compare the airport traffic against average traffic
WITH dep AS(
    SELECT r.departure_airport AS airport,
    COUNT(f.flight_id) AS departs
    FROM routes r INNER JOIN flights f
    ON r.route_no = f.route_no
    GROUP BY r.departure_airport
),
arr AS(
    SELECT r.arrival_airport AS airport,
    COUNT(f.flight_id) AS arrivals
    FROM routes r INNER JOIN flights f
    ON r.route_no = f.route_no
    GROUP BY r.arrival_airport
),
airport_traffic AS(
    SELECT
    COALESCE(dep.airport, arr.airport) AS airport,
    COALESCE(departs, 0) AS departures,
    COALESCE(arrivals, 0) AS arrivals,
    COALESCE(departs, 0) + COALESCE(arrivals, 0) AS total_traffic
    FROM dep FULL OUTER JOIN arr ON dep.airport = arr.airport
),
ranked AS (
SELECT
    airport,
    departures,
    arrivals,
    total_traffic,
    AVG(total_traffic) OVER() AS traffic_rank
    FROM airport_traffic
)
SELECT * FROM ranked;

--6. Running total of flights over time
SELECT DATE(actual_departure) AS flight_date,
    COUNT(*) AS daily_flight_count,
    SUM(COUNT(*)) OVER(ORDER BY DATE(actual_departure)) AS total_running_flight
    FROM flights
    GROUP BY DATE(actual_departure)
    ORDER BY flight_date;

--7. Rank airports within each city
WITH dep AS(
    SELECT r.departure_airport AS airport,
    COUNT(f.flight_id) AS departs
    FROM routes r INNER JOIN flights f
    ON r.route_no = f.route_no
    GROUP BY r.departure_airport
),
arr AS(
    SELECT r.arrival_airport AS airport,
    COUNT(f.flight_id) AS arrivals
    FROM routes r INNER JOIN flights f
    ON r.route_no = f.route_no
    GROUP BY r.arrival_airport
),
airport_traffic AS(
    SELECT
    COALESCE(dep.airport, arr.airport) AS airport,
    COALESCE(departs, 0) AS departures,
    COALESCE(arrivals, 0) AS arrivals,
    COALESCE(departs, 0) + COALESCE(arrivals, 0) AS total_traffic
    FROM dep FULL OUTER JOIN arr ON dep.airport = arr.airport
),
with_city AS(
    SELECT
    at.airport,
    a.city
    FROM airport_traffic at
    LEFT JOIN airports_data a
    ON at.airport = a.airport_code
)
SELECT
    airport,
    city,
    departures,
    arrivals,
    total_traffic,
    RANK() OVER(PARTITION BY city ORDER BY total_traffic) AS city_rank
FROM with_city;
