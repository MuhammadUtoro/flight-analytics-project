--02 KPI_Task
--1. Total number of flights
SELECT COUNT(*) AS total_flight FROM flights;

--2. Number of completed flights
SELECT COUNT(*) AS completed_flights
    FROM flights
    WHERE status = 'Arrived';

--3. Flight completion rate
SELECT ROUND(100.0*SUM(CASE WHEN status = 'Arrived' THEN 1 ELSE 0 END) / COUNT(*),2) as completion_rate FROM flights;

--4. Average departure delay
SELECT AVG(ROUND(EXTRACT(EPOCH FROM(actual_departure - scheduled_departure))/60),0) as departureDelay_in_minutes
    FROM flights
    WHERE status IN ('Departed', 'Arrived');

--5. Average arrival delay
SELECT AVG(ROUND(EXTRACT(EPOCH FROM(actual_arrival - scheduled_arrival))/60),0) as arrivalDelay_in_minutes
    FROM flights
    WHERE status = 'Arrived';

--6. Number cancelled flights
SELECT COUNT(*) 
    FROM flights 
    WHERE status = 'Cancelled';
-- We can also find the rate of cancellation
SELECT ROUND(100.0 * (SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END)) / COUNT(*),2) as cancellation_rate
    FROM flights;

--7. Average flight duration (only completed flight)
SELECT ROUND(AVG(EXTRACT(EPOCH FROM(actual_arrival - actual_departure))/60),2) FROM flights WHERE status = 'Arrived';

-- We can also find the longest flight
SELECT ROUND(MAX(EXTRACT(EPOCH FROM(actual_arrival - actual_departure))/3600),2) AS longest_flight_in_hour FROM flights WHERE status = 'Arrived';
