
-- Drop tables if they exist
IF OBJECT_ID('FactTable', 'U') IS NOT NULL DROP TABLE FactTable;
IF OBJECT_ID('EquipmentDimenzija', 'U') IS NOT NULL DROP TABLE EquipmentDimenzija;
IF OBJECT_ID('EventDimenzija', 'U') IS NOT NULL DROP TABLE EventDimenzija;
IF OBJECT_ID('DivisionDimenzija', 'U') IS NOT NULL DROP TABLE DivisionDimenzija;
IF OBJECT_ID('LocationDimenzija', 'U') IS NOT NULL DROP TABLE LocationDimenzija;
IF OBJECT_ID('MeetDimenzija', 'U') IS NOT NULL DROP TABLE MeetDimenzija;
IF OBJECT_ID('FederationDimenzija', 'U') IS NOT NULL DROP TABLE FederationDimenzija;
IF OBJECT_ID('VremenskaDimenzija', 'U') IS NOT NULL DROP TABLE VremenskaDimenzija;
IF OBJECT_ID('LifterDimenzija', 'U') IS NOT NULL DROP TABLE LifterDimenzija;
IF OBJECT_ID('AgeClassDimenzija', 'U') IS NOT NULL DROP TABLE AgeClassDimenzija;


-- Create EquipmentDimenzija table
CREATE TABLE EquipmentDimenzija (
    EquipmentKey INT IDENTITY(1,1) PRIMARY KEY,
    Equipment NVARCHAR(100)
);

-- Create EventDimenzija table
CREATE TABLE EventDimenzija (
    EventKey INT IDENTITY(1,1) PRIMARY KEY,
    Event NVARCHAR(100)
);

-- Create DivisionDimenzija table
CREATE TABLE DivisionDimenzija (
    DivisionKey INT IDENTITY(1,1) PRIMARY KEY,
    Division NVARCHAR(100)
);

-- Create LocationDimenzija table
CREATE TABLE LocationDimenzija (
    LocationKey INT IDENTITY(1,1) PRIMARY KEY,
    MeetCountry NVARCHAR(100),
    MeetTown NVARCHAR(100)
);

-- Create MeetDimenzija table
CREATE TABLE MeetDimenzija (
    MeetKey INT IDENTITY(1,1) PRIMARY KEY,
    MeetName NVARCHAR(100)
);

-- Create FederationDimenzija table
CREATE TABLE FederationDimenzija (
    FederationKey INT IDENTITY(1,1) PRIMARY KEY,
    Federation NVARCHAR(100)
);

-- Create LifterDimenzija table
CREATE TABLE LifterDimenzija (
    LifterKey INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100),
    Sex NVARCHAR(100),
);

-- Create AgeClassDimenzija table
CREATE TABLE AgeClassDimenzija (
    AgeClassKey INT IDENTITY(1,1) PRIMARY KEY,
    AgeClass NVARCHAR(100)
);


 -- Vremenska Dimenzija 

CREATE TABLE VremenskaDimenzija(
[DateID] INT,
[Time] TIME,
[Date] DATE,
[Day] INT,
[DaySuffix] CHAR(2),
[Weekday] INT,
[WeekDayName] VARCHAR(10),
[WeekDayName_Short] CHAR(3),
[DayOfWeekInMonth] INT,
[DayOfYear] INT,
[WeekOfMonth] INT,
[WeekOfYear] INT,
[Month] INT ,
[MonthName] VARCHAR(10),
[MonthName_Short] CHAR(3),
[Quarter] INT,
[QuarterName] VARCHAR(6),
[MonthYear] CHAR(7),
[Year] INT,
[IsWeekend] BIT,
CONSTRAINT PK_DateID PRIMARY KEY(DateID)
)

TRUNCATE TABLE VremenskaDimenzija

DECLARE @CurrentDate DATE = '1964-09-05'
DECLARE @i INT = 0
WHILE @i < 22000
BEGIN
INSERT INTO [VremenskaDimenzija] (
[DateID],
[Date],
[Time],
[Day],
[DaySuffix],
[Weekday],
[WeekDayName],
[WeekDayName_Short],
[DayOfWeekInMonth],
[DayOfYear],
[WeekOfMonth],
[WeekOfYear],
[Month],
[MonthName],
[MonthName_Short],
[Quarter],
[QuarterName],
[MonthYear],
[Year],
[IsWeekend]
)
SELECT DateID = @i + 1,
DATE = @CurrentDate,
TIME = dateadd( second
       , rand(cast(newid() as varbinary)) * 43200
       , cast('08:00:00' as time) ),
Day = DAY(@CurrentDate),
[DaySuffix] = CASE
WHEN DAY(@CurrentDate) = 1 OR DAY(@CurrentDate) = 21 OR DAY(@CurrentDate) = 31
THEN 'st'
WHEN DAY(@CurrentDate) = 2 OR DAY(@CurrentDate) = 22
THEN 'nd'
WHEN DAY(@CurrentDate) = 3 OR DAY(@CurrentDate) = 23
THEN 'rd'
ELSE 'th'
END,
WEEKDAY = DATEPART(DW, @CurrentDate),
WeekDayName = DATENAME(DW, @CurrentDate),
WeekDayName_Short = UPPER(LEFT(DATENAME(DW, @CurrentDate), 3)),
[DayOfWeekInMonth] = DAY(@CurrentDate),
[DayOfYear] = DATENAME(DY, @CurrentDate),
[WeekOfMonth] = DATEPART(WEEK, @CurrentDate) - DATEPART(WEEK, DATEADD(MM, DATEDIFF(MM, 0, @CurrentDate), 0)) + 1,
[WeekOfYear] = DATEPART(WK, @CurrentDate),
[Month] = MONTH(@CurrentDate),
[MonthName] = DATENAME(MM, @CurrentDate),
[MonthName_Short] = UPPER(LEFT(DATENAME(mm, @CurrentDate), 3)),
[Quarter] = DATEPART(Q, @CurrentDate),
[QuarterName] = CASE
WHEN DATENAME(QQ, @CurrentDate) = 1
THEN 'First'
WHEN DATENAME(QQ, @CurrentDate) = 2
THEN 'Second'
WHEN DATENAME(QQ, @CurrentDate) = 3
THEN 'Third'
WHEN DATENAME(QQ, @CurrentDate) = 4
THEN 'Fourth'
END,
[MonthYear] = UPPER(LEFT(DATENAME(MM, @CurrentDate), 3)) + CAST(YEAR(@CurrentDate) AS VARCHAR(4)),
[Year] = YEAR(@CurrentDate),
[IsWeekend] = CASE
WHEN DATENAME(dw, @CurrentDate) = 'Sunday' OR DATENAME(dw, @CurrentDate) = 'Saturday'
THEN 1
ELSE 0
END
SET @i = @i + 1
SET @CurrentDate = DATEADD(DD, 1, @CurrentDate)
END



-- Create FactTable
CREATE TABLE FactTable (
    FactKey INT IDENTITY(1,1) PRIMARY KEY,
    EquipmentKey INT,
    EventKey INT,
    FederationKey INT,
    DivisionKey INT,
    LocationKey INT,
    DateKey INT,
    LifterKey INT,
    MeetKey INT,
    AgeClassKey INT,
    BestSquat NUMERIC(10,2),
    BestBench NUMERIC(10,2),
    BestDeadlift NUMERIC(10,2),
    TotalKg NUMERIC(10,2),
    Bodyweight NUMERIC(10,2),
    FOREIGN KEY (EquipmentKey) REFERENCES EquipmentDimenzija(EquipmentKey),
    FOREIGN KEY (EventKey) REFERENCES EventDimenzija(EventKey),
    FOREIGN KEY (FederationKey) REFERENCES FederationDimenzija(FederationKey),
    FOREIGN KEY (DivisionKey) REFERENCES DivisionDimenzija(DivisionKey),
    FOREIGN KEY (LocationKey) REFERENCES LocationDimenzija(LocationKey),
    FOREIGN KEY (DateKey) REFERENCES VremenskaDimenzija(DateID),
    FOREIGN KEY (LifterKey) REFERENCES LifterDimenzija(LifterKey),
    FOREIGN KEY (MeetKey) REFERENCES MeetDimenzija(MeetKey),
    FOREIGN KEY (AgeClassKey) REFERENCES AgeClassDimenzija(AgeClassKey)
);


select * from EquipmentDimenzija
select * from EventDimenzija
select * from MeetDimenzija
select * from FederationDimenzija
select * from LifterDimenzija
select * from DivisionDimenzija
select * from LocationDimenzija
select * from AgeClassDimenzija
select * from FactTable
select * from VremenskaDimenzija