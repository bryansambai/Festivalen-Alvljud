-- Skapar databasen och alla tabeller.

IF DB_ID(N'Festivalen_Alvljud') IS NULL
BEGIN
    CREATE DATABASE Festivalen_Alvljud;
END;
GO

USE Festivalen_Alvljud;
GO

CREATE TABLE Customer
(
    CustomerId INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Email NVARCHAR(255) NOT NULL UNIQUE,
    Phone NVARCHAR(30) NOT NULL
);
GO

CREATE TABLE Customer_Order
(
    CustomerOrderId INT IDENTITY(1,1) PRIMARY KEY,
    CustomerId INT NOT NULL,
    OrderDate DATETIME2 NOT NULL,

    CONSTRAINT FK_CustomerOrder_Customer
    FOREIGN KEY (CustomerId)
    REFERENCES Customer(CustomerId)
);
GO

CREATE TABLE Ticket_Type
(
    TicketTypeId INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL UNIQUE,
    Price DECIMAL(10,2) NOT NULL,
    TotalTickets INT NOT NULL,

    CONSTRAINT CK_TicketType_Price
    CHECK (Price >= 0),

    CONSTRAINT CK_TicketType_TotalTickets
    CHECK (TotalTickets > 0)
);
GO

CREATE TABLE Ticket
(
    TicketId INT IDENTITY(1,1) PRIMARY KEY,

    TicketUUID UNIQUEIDENTIFIER
    CONSTRAINT DF_Ticket_TicketUUID 
    DEFAULT NEWID() NOT NULL,

    CustomerOrderId INT NOT NULL,
    TicketTypeId INT NOT NULL,
    PricePaid DECIMAL(10,2) NOT NULL,
    ScannedAt DATETIME2 NULL,

    CONSTRAINT UQ_Ticket_TicketUUID
    UNIQUE (TicketUUID),

    CONSTRAINT FK_Ticket_CustomerOrder
    FOREIGN KEY (CustomerOrderId)
    REFERENCES Customer_Order(CustomerOrderId),

    CONSTRAINT FK_Ticket_TicketType
    FOREIGN KEY (TicketTypeId)
    REFERENCES Ticket_Type(TicketTypeId),

    CONSTRAINT CK_Ticket_PricePaid
    CHECK (PricePaid >= 0)
);
GO

CREATE TABLE Artist
(
    ArtistId INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Country NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE Genre
(
    GenreId INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL UNIQUE
);
GO

CREATE TABLE Artist_Genre
(
    ArtistId INT NOT NULL,
    GenreId INT NOT NULL,

    CONSTRAINT PK_Artist_Genre
    PRIMARY KEY (ArtistId, GenreId),

    CONSTRAINT FK_ArtistGenre_Artist
    FOREIGN KEY (ArtistId)
    REFERENCES Artist(ArtistId),

    CONSTRAINT FK_ArtistGenre_Genre
    FOREIGN KEY (GenreId)
    REFERENCES Genre(GenreId)
);
GO

CREATE TABLE Stage
(
    StageId INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL,
    Capacity INT NOT NULL,

    CONSTRAINT CK_Stage_Capacity
    CHECK (Capacity > 0)
);
GO

CREATE TABLE Performance
(
    PerformanceId INT IDENTITY(1,1) PRIMARY KEY,
    ArtistId INT NOT NULL,
    StageId INT NOT NULL,
    StartTime DATETIME2 NOT NULL,
    EndTime DATETIME2 NOT NULL,

    CONSTRAINT FK_Performance_Artist
    FOREIGN KEY (ArtistId)
    REFERENCES Artist(ArtistId),

    CONSTRAINT FK_Performance_Stage
    FOREIGN KEY (StageId)
    REFERENCES Stage(StageId),

    CONSTRAINT UQ_Performance_Stage_Start
    UNIQUE (StageId, StartTime),

    CONSTRAINT CK_Performance_Time
    CHECK (EndTime > StartTime)
);
GO

CREATE TRIGGER TR_Performance_CheckTimeGap
ON dbo.Performance
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Kontroll 1: Minst 10 minuter mellan framträdanden på samma scen.
    IF EXISTS
    (
        SELECT 1
        FROM Performance
        INNER JOIN inserted
            ON Performance.StageId = inserted.StageId
        WHERE Performance.PerformanceId != inserted.PerformanceId
            AND Performance.StartTime < DATEADD(MINUTE, 10, inserted.EndTime)
            AND Performance.EndTime > DATEADD(MINUTE, -10, inserted.StartTime)
    )
    BEGIN
        ;THROW 50001,
            'Två framträdanden på samma scen måste ha minst 10 minuter mellan dem.',
            1;
    END;

    -- Kontroll 2: En artist får inte ha överlappande framträdanden.
    IF EXISTS
    (
        SELECT 1
        FROM Performance
        INNER JOIN inserted
            ON Performance.ArtistId = inserted.ArtistId
        WHERE Performance.PerformanceId != inserted.PerformanceId
            AND Performance.StartTime < inserted.EndTime
            AND Performance.EndTime > inserted.StartTime
    )
    BEGIN
        ;THROW 50002,
            'En artist kan inte ha två överlappande framträdanden.',
            1;
    END;
END;
GO

CREATE TABLE Volunteer
(
    VolunteerId INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Phone NVARCHAR(30) NOT NULL
);
GO

CREATE TABLE Shift
(
    ShiftId INT IDENTITY(1,1) PRIMARY KEY,
    StageId INT NOT NULL,
    StartTime DATETIME2 NOT NULL,
    EndTime DATETIME2 NOT NULL,

    CONSTRAINT FK_Shift_Stage
    FOREIGN KEY (StageId)
    REFERENCES Stage(StageId),

    CONSTRAINT CK_Shift_Time
    CHECK (EndTime > StartTime)
);
GO

CREATE TABLE Volunteer_Shift
(
    VolunteerId INT NOT NULL,
    ShiftId INT NOT NULL,

    CONSTRAINT PK_Volunteer_Shift
    PRIMARY KEY (VolunteerId, ShiftId),

    CONSTRAINT FK_VolunteerShift_Volunteer
    FOREIGN KEY (VolunteerId)
    REFERENCES Volunteer(VolunteerId),

    CONSTRAINT FK_VolunteerShift_Shift
    FOREIGN KEY (ShiftId)
    REFERENCES Shift(ShiftId)
);
GO



