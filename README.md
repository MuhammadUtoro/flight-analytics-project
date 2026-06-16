# ✈️ Flight Data Analytics Project (PostgreSQL + Tableau)

## 📌 Project Overview

This project explores and analyzes commercial flight operations using SQL and visualizes insights using Tableau.  
The goal is to understand airline performance, route efficiency, airport connectivity, and delay patterns.
The flight database range from 01.10.2025 to 31.01.2026 and I got from this:
https://postgrespro.com/community/demodb

The workflow covers:
- Data exploration in PostgreSQL
- KPI development using SQL
- Route and airport analysis
- Window functions for ranking and comparison
- Interactive dashboards in Tableau

---

## 🧠 Key Business Questions

This project answers the following questions:

### ✈️ Airport & Route Analysis
1. Which airports serve the most destinations?
2. Which airports handle the highest traffic (arrivals + departures)?
3. What are the most popular flight routes?

### 🛩️ Aircraft Performance
4. Which aircraft operate the most routes?
5. Which aircraft experience the highest average delays?

### ⏱️ Delay Analysis
6. Which routes experience the highest average delay?
7. What are the worst-performing routes in terms of punctuality?

---

## 🗄️ Dataset

The dataset includes three main tables:

### `flights`
- flight_id
- route_no
- scheduled_departure
- scheduled_arrival
- actual_departure
- actual_arrival
- status

### `routes`
- route_no
- departure_airport
- arrival_airport
- airplane_code

### `airports_data`
- airport_code
- airport_name

### `airplanes_data`
- airplane_code
- model

---

## 🛠️ Technologies Used

- PostgreSQL (SQL queries, joins, aggregations, window functions)
- Tableau (data visualization)
- Git & GitHub (version control)

---

## 📊 Key SQL Techniques Used

- INNER / LEFT JOIN
- GROUP BY aggregations
- COUNT, AVG calculations
- DATE/TIME difference using `EXTRACT(EPOCH)`
- Window functions:
  - `RANK()`
  - `AVG() OVER()`
- Common Table Expressions (CTEs)

---

## 📊 Tableau Dashboard

The following dashboards were created:

- Airport Traffic Overview
- Route Performance Analysis
- Aircraft Utilization & Delay Comparison
- Flight Delay Distribution

