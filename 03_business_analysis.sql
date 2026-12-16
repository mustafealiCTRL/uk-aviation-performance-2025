-- UK Airline Performance 2025
-- Stage 3: Business Analysis
-- Source: Civil Aviation Authority (CAA)

-- 1. Top 10 airlines by matched flights
SELECT airline_name,
       SUM(number_flights_matched) AS total_matched_flights
FROM flights_clean
GROUP BY airline_name
ORDER BY total_matched_flights DESC
LIMIT 10;

-- 2. Top 5 airports by cancellations
SELECT reporting_airport,
       SUM(number_flights_cancelled) AS total_cancellations
FROM flights_clean
GROUP BY reporting_airport
ORDER BY total_cancellations DESC
LIMIT 5;

-- 3. Flight volumes and cancellations by airline
SELECT airline_name,
       SUM(number_flights_matched) AS total_matched_flights,
       SUM(number_flights_cancelled) AS total_cancellations
FROM flights_clean
GROUP BY airline_name
ORDER BY total_matched_flights DESC
LIMIT 5;

-- 4. Airlines with over 1,000 cancellations
SELECT airline_name,
       SUM(number_flights_cancelled) AS total_cancellations
FROM flights_clean
GROUP BY airline_name
HAVING SUM(number_flights_cancelled) > 1000
ORDER BY total_cancellations DESC;

-- 5. Heathrow cancellation analysis
SELECT airline_name,
       SUM(number_flights_cancelled) AS total_cancellations
FROM flights_clean
WHERE UPPER(reporting_airport) = 'HEATHROW'
GROUP BY airline_name
HAVING SUM(number_flights_cancelled) > 100
ORDER BY total_cancellations DESC;

-- 6. Gatwick flight volume analysis
SELECT airline_name,
       SUM(number_flights_matched) AS total_matched_flights
FROM flights_clean
WHERE UPPER(reporting_airport) = 'GATWICK'
GROUP BY airline_name
HAVING SUM(number_flights_matched) > 5000
ORDER BY total_matched_flights DESC;

-- 7. Weighted average delay
SELECT airline_name,
       SUM(number_flights_matched * adjusted_average_delay)
       / SUM(number_flights_matched) AS weighted_average_delay
FROM flights_clean
WHERE adjusted_average_delay IS NOT NULL
GROUP BY airline_name
HAVING SUM(number_flights_matched) > 0
ORDER BY weighted_average_delay DESC;

-- 8. Cancellation rate
-- Denominator definition pending source validation
SELECT airline_name,
       SUM(number_flights_cancelled) AS total_cancellations,
       ROUND(
           100.0 * SUM(number_flights_cancelled)
           / NULLIF(SUM(number_flights_matched
                      + actual_flights_unmatched
                      + number_flights_cancelled), 0),
           2
       ) AS cancellation_rate
FROM flights_clean
GROUP BY airline_name
ORDER BY cancellation_rate DESC NULLS LAST;