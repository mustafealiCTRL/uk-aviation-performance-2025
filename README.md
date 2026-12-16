# UK Aviation Performance Analysis | 2025
## Dashboard Preview

![UK Aviation Performance Dashboard](dashboard.png)
## 1. Project Overview

This project analyses UK aviation performance throughout 2025, focusing on flight volumes, cancellations, average delays and differences between airlines and airports.

The objective was to transform raw aviation statistics into reliable, actionable insights through an end-to-end data processing and reporting workflow.

## 2. Data Source

- Source: UK Civil Aviation Authority (CAA)
- Dataset: 2025 Annual Punctuality Statistics — Full Analysis
- Reporting period: 2025
- Original dataset: 7,655 records and 25 columns
- Cleaned dataset: 7,655 records and 27 columns

## 3. Tools and Technologies

- PostgreSQL — data storage and processing
- SQL — data validation, cleaning and analysis
- pgAdmin 4 — database management
- Power Query — data transformation
- DAX — KPI calculations
- Power BI — interactive reporting and visualisation

## 4. Data Processing Workflow

1. Extracted the original CSV dataset from the CAA.
2. Imported the raw data into PostgreSQL.
3. Checked for missing values, duplicate records, negative flight counts and invalid percentages.
4. Created a cleaned table while preserving the original dataset.
5. Adjusted average delay values where no matched flights existed.
6. Transformed flight type codes into readable categories using CASE statements.
7. Conducted business analysis using SQL aggregations, filtering and weighted calculations.
8. Exported the cleaned dataset into Power BI using CSV.
9. Configured data types and created DAX measures.
10. Developed an interactive dashboard with airline, airport and flight type filters.
11. Reconciled dashboard KPIs against PostgreSQL results.

## 5. Key Findings

| Metric | Result |
|---|---:|
| Total reported flights | 1,930,871 |
| Matched flights | 1,910,536 |
| Unmatched flights | 252 |
| Cancelled flights | 20,083 |
| Weighted average delay | 15.12 minutes |
| Cancellation rate | 1.04% |

- easyJet UK recorded the highest matched flight volume, with 371,893 flights.
- Heathrow recorded the highest number of cancellations, with 6,376.
- Air India recorded the highest weighted average delay among airlines with at least 1,000 matched flights, at approximately 32.8 minutes.
- Scheduled flights accounted for 97.36% of matched flights, compared with 2.64% for charter flights.

## 6. Data Quality Assurance

All five dashboard KPIs were independently recalculated or reconciled using PostgreSQL and matched the displayed Power BI results.

Weighted averages were used to account for differences in flight volumes between aggregated records.

Missing delay measurements were distinguished from genuine zero-minute delays.

A minimum threshold of 1,000 matched flights was applied to the airline delay ranking to reduce the influence of small samples.

## 7. Limitations

- The dataset contains aggregated flight records rather than individual flight-level observations.
- Flights between reporting airports may be counted at both airports.
- Cancellation volumes alone do not indicate which airport has the worst cancellation rate.
- The transfer between PostgreSQL and Power BI was performed manually using CSV.
- Annual data limits analysis of monthly and seasonal trends.

## 8. Future Improvements

- Automate data ingestion and transformation.
- Establish a direct PostgreSQL connection to Power BI.
- Develop a dimensional data model.
- Incorporate monthly and historical datasets.
- Implement automated data quality checks.
- Introduce year-on-year performance comparisons.

## 9. Project Files

- 01_data_validation.sql
- 02_data_cleaning.sql
- 03_business_analysis.sql
- 04_final_kpi_validation.sql
- Original CAA dataset
- Cleaned aviation dataset
- Power BI dashboard

## 10. Data Attribution

UK Civil Aviation Authority — 2025 Annual Punctuality Statistics.

https://www.caa.co.uk/data-and-analysis/uk-aviation-market/flight-punctuality/uk-flight-punctuality-statistics/2025/
