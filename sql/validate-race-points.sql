-- Run after loading the warehouse. Apply no country filter for this check.
USE F1_DW;
GO

DECLARE @Season int = 2024;
DECLARE @Constructor nvarchar(100) = N'McLaren';

-- Expected for the assignment snapshot: McLaren 609, Ferrari 595.
SELECT
    constructor.ConstructorName,
    SUM(result.Points) AS RaceResultPoints
FROM dbo.FactRaceResult AS result
JOIN dbo.DimDate AS race_date ON race_date.DateKey = result.DateKey
JOIN dbo.DimConstructor AS constructor ON constructor.ConstructorKey = result.ConstructorKey
WHERE race_date.YearNumber = @Season
GROUP BY constructor.ConstructorName
ORDER BY RaceResultPoints DESC, constructor.ConstructorName;

-- Expected: Lando Norris 344 and Oscar Piastri 265.
SELECT
    driver.FullName AS DriverName,
    SUM(result.Points) AS RaceResultPoints
FROM dbo.FactRaceResult AS result
JOIN dbo.DimDate AS race_date ON race_date.DateKey = result.DateKey
JOIN dbo.DimConstructor AS constructor ON constructor.ConstructorKey = result.ConstructorKey
JOIN dbo.DimDriver AS driver ON driver.DriverKey = result.DriverKey
WHERE race_date.YearNumber = @Season
  AND constructor.ConstructorName = @Constructor
GROUP BY driver.AlternateDriverID, driver.FullName
ORDER BY RaceResultPoints DESC, DriverName;
