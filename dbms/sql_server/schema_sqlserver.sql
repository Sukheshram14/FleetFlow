
IF DB_ID(N'FleetFlowDB') IS NULL
BEGIN
    CREATE DATABASE FleetFlowDB;
END;
GO

USE FleetFlowDB;
GO

DROP TABLE IF EXISTS Invoice;
DROP TABLE IF EXISTS MaintenanceLog;
DROP TABLE IF EXISTS Rental;
DROP TABLE IF EXISTS Customer;
DROP TABLE IF EXISTS Vehicle;
DROP TABLE IF EXISTS Branche;
GO

CREATE TABLE Branche (
    BranchID INT IDENTITY(1,1) PRIMARY KEY,
    BranchName NVARCHAR(100),
    City NVARCHAR(50)
);
GO

CREATE TABLE Vehicle (
    VehicleID INT IDENTITY(1,1) PRIMARY KEY,
    PlateNumber NVARCHAR(20) NOT NULL UNIQUE,
    Category NVARCHAR(30),
    Make NVARCHAR(50),
    Model NVARCHAR(50),
    Mileage INT DEFAULT 0,
    BranchID INT,
    Status NVARCHAR(20) DEFAULT 'Available',
    CONSTRAINT FK_Vehicle_Branche FOREIGN KEY (BranchID) REFERENCES Branche(BranchID)
);
GO

CREATE TABLE Customer (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    LicenseNumber NVARCHAR(30) UNIQUE,
    Phone NVARCHAR(20)
);
GO

CREATE TABLE Rental (
    RentalID INT IDENTITY(1,1) PRIMARY KEY,
    VehicleID INT,
    CustomerID INT,
    StartDate DATE NOT NULL,
    ExpectedReturnDate DATE NOT NULL,
    ActualReturnDate DATE,
    DailyRate DECIMAL(10,2),
    CONSTRAINT CK_Rental_DailyRate CHECK (DailyRate >= 0),
    CONSTRAINT FK_Rental_Vehicle FOREIGN KEY (VehicleID) REFERENCES Vehicle(VehicleID),
    CONSTRAINT FK_Rental_Customer FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);
GO

CREATE TABLE MaintenanceLog (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    VehicleID INT,
    ServiceDate DATE,
    Description NVARCHAR(200),
    Cost DECIMAL(10,2),
    CONSTRAINT FK_MaintenanceLog_Vehicle FOREIGN KEY (VehicleID) REFERENCES Vehicle(VehicleID)
);
GO

CREATE TABLE Invoice (
    InvoiceID INT IDENTITY(1,1) PRIMARY KEY,
    RentalID INT,
    TotalAmount DECIMAL(10,2),
    LateFee DECIMAL(10,2) DEFAULT 0,
    IssuedDate DATE,
    CONSTRAINT FK_Invoice_Rental FOREIGN KEY (RentalID) REFERENCES Rental(RentalID)
);
GO
