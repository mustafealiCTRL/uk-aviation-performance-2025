SELECT
    100.0 * SUM(number_flights_cancelled)
    / SUM(number_flights_matched + number_flights_cancelled + actual_flights_unmatched)
    AS cancellation_rate
FROM flights_clean;