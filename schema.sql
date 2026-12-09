Create database if not exists FleetFlowDB;
use FleetFlowDB

create Table Branche (
    BranchID INT Auto_increment primary key,
    BranchName varchar (100),
    City varchar(50)
);

create table Vehicle (
    VehicleID INT Auto_increment primary key,
    PlateNumber varchar(20) unique not null,
    Category varchar(30),
    Make varchar(50),
    Model VARCHAR(50),
    Mileage INT default 0,
    BranchID INT,
    Status varchar(20) default 'Available',
    Foreign key (BranchID) references Branche(BranchID)
);


create table Customer (
    CustomerID INT Auto_increment primary key,
    FirstName varchar(50),
    LastName varchar(50),
    LicenseNumber varchar(30) unique,
    Phone varchar(20)
);

create table Rental (
    RentalID INT Auto_increment primary key,
    VehicleID INT,
    CustomerID INT,
    StartDate Date not null,
    ExpectedReturnDate Date not null,
    ActualReturnDate Date,
    DailyRate Decimal(10,2) check (DailyRate>=0),
    Foreign key (VehicleID) references Vehicle(VehicleID),
    Foreign key (CustomerID) references Customer(CustomerID)
    
);

CREATE TABLE MaintenanceLog (
    LogID INT AUTO_INCREMENT PRIMARY KEY,
    VehicleID INT,
    ServiceDate DATE,
    Description VARCHAR(200),
    Cost DECIMAL(10,2),
    FOREIGN KEY (VehicleID) REFERENCES Vehicle(VehicleID)
);

CREATE TABLE Invoice (
    InvoiceID INT AUTO_INCREMENT PRIMARY KEY,
    RentalID INT,
    TotalAmount DECIMAL(10,2),
    LateFee DECIMAL(10,2) DEFAULT 0,
    IssuedDate DATE,
    FOREIGN KEY (RentalID) REFERENCES Rental(RentalID)
);

