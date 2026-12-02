# Formula 1 Performance Analysis

A Power BI and SQL Server case study on Formula 1 constructor performance and driver contributions. I developed this project as part of university coursework in data warehousing and business intelligence.

## Analysis question

Which constructors scored the most race-result points in a selected season, and how much did each driver contribute to their team's total?

## Dashboard preview

![Power BI dashboard comparing constructor performance by season and circuit country](images/dashboard-overview.png)

- [Download Power BI report (.pbix)](power-bi/F1-Performance-Report.pbix)
- [View the driver contribution drill-through](images/driver-contribution.png)

The report supports filtering by season and circuit country, drilling down from season to constructor to driver, and opening a detailed driver contribution view. The screenshots show saved filter selections. The 2024 finding below covers all countries in the supplied data.

## 2024 finding

McLaren led the supplied 2024 race-results data with **609 points**, followed by Ferrari with **595**. Lando Norris contributed **344 points (56.5%)** of McLaren's total, and Oscar Piastri contributed **265 points (43.5%)**.

The [SQL validation script](sql/validate-race-points.sql) shows how to calculate the constructor rankings and driver contributions from the loaded warehouse.

## Data and metric definitions

- **Race-result points** are the sum of the points recorded in the source race-results table for the selected filters. Official championship standings use a separate points total.
- The coursework snapshot contains **27,282 race-result records**. The 2026 coverage is partial and includes results from the Australian and Chinese Grands Prix.

## Implementation

I modeled the race results in SQL Server, built the ETL pipeline in SSIS, and created the dashboard in Power BI. I also built a multidimensional SSAS cube and explored it through Excel pivot tables.

| Component | Repository files |
| --- | --- |
| SQL Server | [Database setup, warehouse schema, and validation queries](sql/) |
| SSIS | [Staging and warehouse load packages](ssis/F1_DWBI_Solution/) |
| SSAS | [Multidimensional cube and dimensions](ssas/F1_SSAS/) |
| Excel | [OLAP workbook](excel/F1-OLAP-Operations.xlsx) |
| Setup | [Technical setup and data requirements](docs/setup.md) |
