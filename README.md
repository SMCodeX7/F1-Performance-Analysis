# Formula 1 Performance Analysis

A Power BI and SQL Server case study on constructor performance and driver contributions. I developed this project as part of university coursework in data warehousing and business intelligence.

## Analysis question

Which constructors scored the most race-result points in a selected season, and which drivers contributed most to each team's total?

## Dashboard preview

![Power BI dashboard showing constructor performance by season and circuit country](images/dashboard-overview.png)

The screenshot shows a saved report view with its own filters. The 2024 finding below covers all countries in the supplied dataset.

## What the report shows

- A comparison of constructor points by season, with filters for season and circuit country.
- A drill-down from season to constructor to driver.
- A [driver contribution drill-through](images/driver-contribution.png) for closer analysis.

I used SQL Server to model the race results, SSIS to load the data warehouse, and Power BI to build the interactive report. I also built an SSAS cube and used Excel pivot tables to explore the data.

## Example finding

In the supplied 2024 race-results data, McLaren led with **609 points**, followed by Ferrari with **595**. Lando Norris contributed **344 points**, about **56.5%** of McLaren's total. Oscar Piastri contributed the remaining **265 points**.

The [2024 validation queries](sql/validate-race-points.sql) show how the constructor totals and driver contributions are calculated from the loaded warehouse.

## Data and metric definitions

- **Race-result points** are the sum of points recorded in the source results table for the selected filters. Official championship standings use a separate points total.
- The source snapshot contains **27,282 result records**. Its 2026 coverage is partial, with results from only the Australian and Chinese Grands Prix.

## Project files

- [SQL Server schema and validation queries](sql/)
- [SSIS data-loading project](ssis/F1_DWBI_Solution/)
- [SSAS multidimensional cube project](ssas/F1_SSAS/)
- [Excel OLAP workbook](excel/F1-OLAP-Operations.xlsx)
- [Technical setup and data requirements](docs/setup.md)
- [Editable Power BI report](power-bi/F1-Performance-Report.pbix)
