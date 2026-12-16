-- UK Airline Performance 2025
-- Stage 2: Data Cleaning
-- Source: Civil Aviation Authority (CAA)

-- Create cleaned dataset
CREATE TABLE IF NOT EXISTS flights_clean AS
SELECT *,
       CASE
           WHEN number_flights_matched = 0 THEN NULL
           ELSE average_delay_mins
       END AS adjusted_average_delay,
       CASE
           WHEN scheduled_charter = 'S' THEN 'Scheduled'
WHEN scheduled_charter = 'C' THEN 'Chartered'           ELSE 'Unknown'
       END AS flight_type
FROM flights_raw;

-- Validate cleaned record count
SELECT COUNT(*) AS total_cleaned_records
FROM flights_clean;

-- Validate adjusted delays
SELECT COUNT(*) AS invalid_adjusted_delays
FROM flights_clean
WHERE number_flights_matched = 0
AND adjusted_average_delay IS NOT NULL;

-- Validate flight type categories
SELECT flight_type, COUNT(*) AS total_records
FROM flights_clean
GROUP BY flight_type;