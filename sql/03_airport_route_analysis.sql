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

--4. Which aircraft perform the most routes?
SELECT a.airplane_code, a.model,
    COUNT(r.route_no) AS route_count
    FROM airplanes_data a
    LEFT JOIN routes r
    ON a.airplane_code = r.airplane_code
    GROUP BY a.airplane_code
    ORDER BY route_count DESC;

--5. What is the average flight duration by aircrat models?
SELECT a.airplane_code, a.model,
    ROUND(AVG(EXTRACT(EPOCH FROM(f.actual_arrival - f.actual_departure))/60),1) AS avg_flight_duration
    FROM airplanes_data a
    LEFT JOIN routes r
    ON a.airplane_code = f.airplane_code
    LEFT JOIN flights f
    ON f.route_no = r.route_no
    GROUP BY a.airplane_code
    ORDER BY avg_flight_duration DESC;

--6. Which aircraft is most often delayed?
SELECT a.airplane_code,
ROUND(AVG(EXTRACT(EPOCH FROM(f.actual_arrival - f.scheduled_arrival))/3600),1) AS delay_in_mins
    FROM airplanes_data a
    LEFT JOIN routes r
    ON a.airplane_code = r.airplane_code
    LEFT JOIN flights f
    ON f.route_no = r.route_no
    GROUP BY a.airplane_code
    ORDER BY delay_in_mins DESC;

--7. Which routes have the highest average delay?
SELECT r.route_no, r.departure_airport, r.arrival_airport,
    ROUND(AVG(EXTRACT(EPOCH FROM(f.actual_arrival - f.scheduled_arrival))/60),1) AS delay_in_mins
    FROM routes r
    INNER JOIN flights f
    ON r.route_no = f.route_no
    WHERE f.actual_arrival IS NOT NULL AND f.scheduled_arrival IS NOT NULL
    GROUP BY r.route_no, r.departure_airport, r.arrival_airport
    ORDER BY delay_in_mins DESC
    LIMIT 5;

