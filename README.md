# Formula 1 Performance Analysis

A Power BI and SQL Server case study on constructor performance and driver contributions. I developed this project as part of university coursework in data warehousing and business intelligence.

## Analysis question

Which constructors scored the most race-result points in a selected season, and which drivers contributed most to each team's total?

## What the report shows

- A comparison of constructor points by season, with filters for season and circuit country.
- A drill-down from season to constructor to driver.
- A drill-through page for examining driver contributions in more detail.

I used SQL Server to model the race results, SSIS to load the data, and Power BI to build the interactive report.

## Example finding

In the supplied 2024 race-results data, McLaren led with 609 points, followed by Ferrari with 595. Lando Norris contributed 344 points, about 56.5% of McLaren's total.

## Data and metric definitions

- **Race-result points** are the sum of points recorded in the source results table for the selected filters. Official championship points are a separate measure.
- The source snapshot contains 27,282 result records. Its 2026 coverage is partial, with results from only the Australian and Chinese Grands Prix.
