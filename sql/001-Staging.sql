USE F1_Staging;
GO

-- Staging Races Table
CREATE TABLE dbo.StgRace (
    raceId int NOT NULL,
    [year] int NOT NULL,
    round int NOT NULL,
    circuitId int NOT NULL,
    [name] nvarchar(100) NOT NULL,
    [date] date NOT NULL,
    [time] nvarchar(50) NULL,
    url nvarchar(300) NOT NULL,
    fp1_date nvarchar(50) NULL,
    fp1_time nvarchar(50) NULL,
    fp2_date nvarchar(50) NULL,
    fp2_time nvarchar(50) NULL,
    fp3_date nvarchar(50) NULL,
    fp3_time nvarchar(50) NULL,
    quali_date nvarchar(50) NULL,
    quali_time nvarchar(50) NULL,
    sprint_date nvarchar(50) NULL,
    sprint_time nvarchar(50) NULL
);

-- Staging Results Table
CREATE TABLE dbo.StgRaceResult (
    resultId int NOT NULL,
    raceId int NOT NULL,
    driverId int NOT NULL,
    constructorId int NOT NULL,
    number nvarchar(50) NULL,
    grid nvarchar(50) NULL,
    position nvarchar(50) NULL,
    positionText nvarchar(10) NOT NULL,
    positionOrder int NOT NULL,
    points float NOT NULL,
    laps int NOT NULL,
    [time] nvarchar(50) NULL,
    milliseconds nvarchar(50) NULL,
    fastestLap nvarchar(50) NULL,
    [rank] nvarchar(50) NULL,
    fastestLapTime nvarchar(50) NULL,
    fastestLapSpeed nvarchar(50) NULL,
    statusId int NOT NULL
);

-- Staging Drivers Table
CREATE TABLE dbo.StgDriver (
    driverId int NOT NULL,
    driverRef nvarchar(100) NOT NULL,
    [number] nvarchar(50) NULL,
    code nvarchar(50) NULL,
    forename nvarchar(100) NOT NULL,
    surname nvarchar(100) NOT NULL,
    dob nvarchar(50) NULL,
    nationality nvarchar(100) NULL,
    url nvarchar(300) NULL
);

-- Staging Constructors Table
CREATE TABLE dbo.StgConstructor (
    constructorId int NOT NULL,
    constructorRef nvarchar(100) NOT NULL,
    [name] nvarchar(100) NOT NULL,
    nationality nvarchar(100) NULL,
    url nvarchar(300) NULL
);

-- Staging Circuits Table
CREATE TABLE dbo.StgCircuit (
    circuitId int NOT NULL,
    circuitRef nvarchar(100) NOT NULL,
    [name] nvarchar(150) NOT NULL,
    location nvarchar(100) NULL,
    country nvarchar(100) NULL,
    lat nvarchar(50) NULL,
    lng nvarchar(50) NULL,
    alt nvarchar(50) NULL,
    url nvarchar(300) NULL
);
