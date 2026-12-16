-- UK Airline Performance 2025
-- Stage 1: Data Validation
-- Source: Civil Aviation Authority (CAA)

-- 1. Total records
SELECT COUNT(*) AS total_records
FROM flights_raw;

-- 2. Missing airline names
SELECT COUNT(*) AS missing_airlines
FROM flights_raw
WHERE airline_name IS NULL;

-- 3. Missing average delays
SELECT COUNT(*) AS missing_delays
FROM flights_raw
WHERE average_delay_mins IS NULL;

-- 4. Duplicate records
SELECT reporting_period,
       reporting_airport,
       origin_destination_country,
       origin_destination,
       airline_name,
       scheduled_charter,
       COUNT(*) AS duplicate_count
FROM flights_raw
GROUP BY reporting_period,
         reporting_airport,
         origin_destination_country,
         origin_destination,
         airline_name,
         scheduled_charter
HAVING COUNT(*) > 1;

-- 5. Negative cancellations
SELECT COUNT(*) AS invalid_cancellations
FROM flights_raw
WHERE number_flights_cancelled < 0;

-- 6. Negative matched flights
SELECT COUNT(*) AS invalid_matched_flights
FROM flights_raw
WHERE number_flights_matched < 0;

-- 7. Invalid cancellation percentages
SELECT COUNT(*) AS invalid_percentages
FROM flights_raw
WHERE flights_cancelled_percent < 0
   OR flights_cancelled_percent > 100;