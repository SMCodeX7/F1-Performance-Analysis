-- Checking Date Dimension After Data Flow
USE F1_DW;
GO

SELECT COUNT(*) FROM dbo.DimDate;
SELECT TOP 10 * FROM dbo.DimDate;

-- Checking Constructor Dimension After Data Flow
USE F1_DW;
GO

SELECT COUNT(*) FROM dbo.DimConstructor;
SELECT TOP 10 * FROM dbo.DimConstructor;

-- Checking Circuit Dimension After Data Flow
USE F1_DW;
GO

SELECT COUNT(*) AS DimCircuitCount FROM dbo.DimCircuit;
SELECT TOP 10 * FROM dbo.DimCircuit;

-- Checking Driver Dimension After Data Flow
USE F1_DW;
GO

SELECT TOP 10 * FROM dbo.DimDriver ORDER BY DriverKey;
SELECT COUNT(*) AS DimDriverCount FROM dbo.DimDriver;

-- Checking First Driver Row
USE F1_DW;
GO

SELECT
    DriverKey,
    AlternateDriverID,
    FullName,
    Nationality,
    StartDate,
    EndDate,
    IsCurrent,
    ModifiedDate
FROM dbo.DimDriver
WHERE AlternateDriverID = 1
ORDER BY DriverKey;

-- Simulate Historical Change
USE F1_Staging;
GO

UPDATE dbo.StgDriver
SET nationality = 'TestCountry'
WHERE driverId = 1;

-- SCD Verification
USE F1_DW;
GO

SELECT
    DriverKey,
    AlternateDriverID,
    FullName,
    Nationality,
    StartDate,
    EndDate,
    IsCurrent,
    ModifiedDate
FROM dbo.DimDriver
WHERE AlternateDriverID = 1
ORDER BY DriverKey;

-- Checking Race Result Fact After Data Flow
USE F1_DW;
GO

SELECT COUNT(*) AS FactRaceResultCount
FROM dbo.FactRaceResult;

SELECT TOP 10 *
FROM dbo.FactRaceResult
ORDER BY RaceResultKey;
