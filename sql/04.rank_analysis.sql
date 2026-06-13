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
