USE F1_DW;
GO

-- Create DimDate
CREATE TABLE dbo.DimDate (
    DateKey int NOT NULL PRIMARY KEY,
    FullDate date NOT NULL,
    DayNumber int NOT NULL,
    MonthNumber int NOT NULL,
    MonthName nvarchar(20) NOT NULL,
    QuarterNumber int NOT NULL,
    YearNumber int NOT NULL
);

-- Create DimDriver
CREATE TABLE dbo.DimDriver (
    DriverKey int IDENTITY(1,1) PRIMARY KEY,
    AlternateDriverID int NOT NULL,
    DriverRef nvarchar(100) NOT NULL,
    DriverNumber nvarchar(50) NULL,
    DriverCode nvarchar(50) NULL,
    Forename nvarchar(100) NOT NULL,
    Surname nvarchar(100) NOT NULL,
    FullName nvarchar(250) NOT NULL,
    DOB date NULL,
    Nationality nvarchar(100) NULL,
    StartDate datetime NOT NULL,
    EndDate datetime NULL,
    IsCurrent bit NOT NULL,
    InsertDate datetime NOT NULL DEFAULT GETDATE(),
    ModifiedDate datetime NULL
);

-- Create DimConstructor
CREATE TABLE dbo.DimConstructor (
    ConstructorKey int IDENTITY(1,1) PRIMARY KEY,
    AlternateConstructorID int NOT NULL,
    ConstructorRef nvarchar(100) NOT NULL,
    ConstructorName nvarchar(100) NOT NULL,
    Nationality nvarchar(100) NULL,
    InsertDate datetime NOT NULL DEFAULT GETDATE(),
    ModifiedDate datetime NULL
);

-- Create DimCircuit
CREATE TABLE dbo.DimCircuit (
    CircuitKey int IDENTITY(1,1) PRIMARY KEY,
    AlternateCircuitID int NOT NULL,
    CircuitRef nvarchar(100) NOT NULL,
    CircuitName nvarchar(150) NOT NULL,
    Location nvarchar(100) NULL,
    Country nvarchar(100) NULL,
    Latitude decimal(10,6) NULL,
    Longitude decimal(10,6) NULL,
    Altitude int NULL,
    InsertDate datetime NOT NULL DEFAULT GETDATE(),
    ModifiedDate datetime NULL
);

-- Create DimRace
CREATE TABLE dbo.DimRace (
    RaceKey int IDENTITY(1,1) PRIMARY KEY,
    AlternateRaceID int NOT NULL,
    RaceName nvarchar(100) NOT NULL,
    RaceYear int NOT NULL,
    RoundNumber int NOT NULL,
    CircuitKey int NOT NULL,
    RaceDate date NOT NULL,
    RaceTime nvarchar(20) NULL,
    InsertDate datetime NOT NULL DEFAULT GETDATE(),
    ModifiedDate datetime NULL
);

-- Create FactRaceResult
CREATE TABLE dbo.FactRaceResult (
    RaceResultKey int IDENTITY(1,1) PRIMARY KEY,
    ResultID_NK int NOT NULL,
    DateKey int NOT NULL,
    DriverKey int NOT NULL,
    ConstructorKey int NOT NULL,
    CircuitKey int NOT NULL,
    RaceKey int NOT NULL,
    GridPosition int NULL,
    FinishPosition int NULL,
    PositionOrder int NOT NULL,
    Points float NOT NULL,
    Laps int NOT NULL,
    RaceTimeMilliseconds int NULL,
    FastestLap int NULL,
    FastestLapTime nvarchar(50) NULL,
    FastestLapSpeed float NULL,
    accm_txn_create_time datetime NOT NULL,
    accm_txn_complete_time datetime NULL,
    txn_process_time_hours decimal(10,2) NULL
);

-- Sets a default value for accm_txn_create_time
ALTER TABLE dbo.FactRaceResult
ADD CONSTRAINT DF_FactRaceResult_accm_txn_create_time
DEFAULT GETDATE() FOR accm_txn_create_time;

-- To Confirm DW Tables' Existance
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

-- To Check Default Constraint
SELECT dc.name AS DefaultConstraintName,
       c.name AS ColumnName,
       dc.definition
FROM sys.default_constraints dc
JOIN sys.columns c
    ON dc.parent_object_id = c.object_id
   AND dc.parent_column_id = c.column_id
WHERE dc.parent_object_id = OBJECT_ID('dbo.FactRaceResult')
  AND c.name = 'accm_txn_create_time';

-- To Confirm Staging Tables' Existance
USE F1_Staging;
GO

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';
