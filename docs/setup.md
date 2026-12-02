# Technical setup

## Open the Power BI report

[Download Power BI report (.pbix)](../power-bi/F1-Performance-Report.pbix) and open the downloaded file in Power BI Desktop. Check **File → Options and settings → Data source settings** before refreshing. If the report points to a different SQL Server instance, update the connection to your instance and load the warehouse using the steps below.

You can also view the [dashboard overview](../images/dashboard-overview.png) and [driver contribution drill-through](../images/driver-contribution.png) directly on GitHub.

## Requirements for rebuilding the warehouse

- SQL Server with permission to create databases and tables.
- Visual Studio with the SQL Server Integration Services and Analysis Services project extensions.
- Microsoft OLE DB Driver 19 for SQL Server. The supplied relational connection definitions use Windows authentication.
- The source CSVs `races.csv`, `results.csv`, `circuits.csv`, `constructors.csv`, and `drivers.csv`. Obtain them separately. Matching the README figures requires the original coursework snapshot.
- An SSAS multidimensional instance and Excel if you want to process the cube and refresh the workbook.

## 1. Create the databases and tables

Run the scripts in this order against your SQL Server instance:

1. [000-Create-Databases.sql](../sql/000-Create-Databases.sql)
2. [001-Staging.sql](../sql/001-Staging.sql)
3. [002-DW.sql](../sql/002-DW.sql)

These scripts set up `F1_SourceDB`, `F1_Staging`, and `F1_DW`. Run the staging and warehouse schema scripts against empty databases.

## 2. Prepare the source files and run SSIS

1. Import `races.csv` into `F1_SourceDB.dbo.Race` and `results.csv` into `F1_SourceDB.dbo.Results`. When defining the source tables, match their column types and sizes to `F1_Staging.dbo.StgRace` and `F1_Staging.dbo.StgRaceResult`, respectively.
2. Put `circuits.csv`, `constructors.csv`, and `drivers.csv` in `C:\F1Data`, or update the corresponding flat-file connections in SSIS.
3. Open the [SSIS solution](../ssis/F1_DWBI_Solution/F1_DWBI_Solution.sln). Replace `localhost` with your SQL Server instance name if needed, and verify the database and flat-file connections.
4. Run `F1_Load_Staging.dtsx`, followed by `F1_Load_DW.dtsx`.

The optional `F1_Update_FactRaceResult.dtsx` package uses the separate simulated `fact_completion_updates.csv` file from the coursework. The 2024 points analysis can run without this exercise.

## 3. Validate the warehouse

Run [003-Dimensions.sql](../sql/003-Dimensions.sql) to inspect the loaded dimensions. Then run [validate-race-points.sql](../sql/validate-race-points.sql) against `F1_DW`.

With the original snapshot and no country filter, the expected results are:

| Check | Expected race-result points |
| --- | ---: |
| McLaren, 2024 | 609 |
| Ferrari, 2024 | 595 |
| Lando Norris for McLaren, 2024 | 344 |
| Oscar Piastri for McLaren, 2024 | 265 |

These totals were checked against the coursework CSVs. Deployment and refresh depend on your local SQL Server and Microsoft BI configuration.

## 4. Deploy the SSAS cube and refresh Excel

1. Open the [SSAS solution](../ssas/F1_SSAS/F1_SSAS.sln).
2. Set its relational data source to the loaded `F1_DW` database and its deployment target to your SSAS multidimensional instance.
3. Deploy and process the cube.
4. Open the [Excel OLAP workbook](../excel/F1-OLAP-Operations.xlsx), point its OLAP connections to your deployed cube, and refresh the pivot tables.
