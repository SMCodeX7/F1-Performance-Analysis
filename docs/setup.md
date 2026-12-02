# Data warehouse and OLAP setup

The dashboard screenshots can be viewed directly in GitHub. They show saved report examples with their original filters. The separate 2024 result in the README is for all countries in the supplied race-results snapshot.

## SQL Server and SSIS

Use SQL Server and Visual Studio with the Integration Services and Analysis Services project extensions. The SSIS and SSAS relational data sources use the MSOLEDBSQL19 provider and Windows authentication. Replace the local server placeholder `localhost` if your SQL Server instance uses another name.

1. Execute `000-Create-Databases.sql`, `001-Staging.sql`, and `002-DW.sql` in that order. The schema scripts are for an empty staging database and warehouse.
2. Import the source snapshot's `races.csv` and `results.csv` into `F1_SourceDB.dbo.Race` and `F1_SourceDB.dbo.Results`. Match column types and sizes to the corresponding staging tables, `StgRace` and `StgRaceResult`.
3. Place `circuits.csv`, `constructors.csv`, and `drivers.csv` in `C:\F1Data` or set your own paths in the SSIS flat-file connection managers. Open the SSIS solution, verify each relational and flat-file connection, and run `F1_Load_Staging.dtsx` followed by `F1_Load_DW.dtsx`.
4. Run `003-Dimensions.sql` to inspect the loaded dimensions and `validate-race-points.sql` to compare the 2024 totals with the README. Totals can differ for a different source snapshot.
5. The optional `F1_Update_FactRaceResult.dtsx` exercise also requires the assignment's simulated `fact_completion_updates.csv`. Its checks are in `004-Accumulating Fact Validation.sql`.

## SSAS and Excel

Open the SSAS solution, set the relational data source and deployment target, and deploy and process the cube on an Analysis Services **multidimensional** instance. Update the Excel workbook's OLAP connections to your cube instance before refreshing the pivot tables.

The original race CSVs and editable Power BI file are kept outside this repository pending confirmation of the source dataset and its redistribution terms. The projects were checked for structure and known machine-specific settings. Deployment, processing, and refresh require testing in SQL Server, Visual Studio, and Excel.
