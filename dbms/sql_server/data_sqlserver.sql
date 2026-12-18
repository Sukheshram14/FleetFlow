
-- FleetFlowDB - Additional Sample Data
-- Sprint 1 - S1-T4
-- Run schema_sqlserver.sql first,
-- then sample_data_sqlserver.sql,
-- then execute this script ONCE.

USE FleetFlowDB;
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    ------------------------------------------------
    -- 1. BRANCHE: Add 7 records (Total = 10)
    ------------------------------------------------
    INSERT INTO Branche (BranchName, City)
    VALUES
    (N'FleetFlow Mumbai', N'Mumbai'),
    (N'FleetFlow Delhi', N'Delhi'),
    (N'FleetFlow Pune', N'Pune'),
    (N'FleetFlow Kochi', N'Kochi'),
    (N'FleetFlow Coimbatore', N'Coimbatore'),
    (N'FleetFlow Mysuru', N'Mysuru'),
    (N'FleetFlow Kolkata', N'Kolkata');

    ------------------------------------------------
    -- 2. CUSTOMER: Add 7 records (Total = 10)
    ------------------------------------------------
    INSERT INTO Customer
        (FirstName, LastName, LicenseNumber, Phone)
    VALUES
    (N'Karthik', N'Rajan', N'DL-TN-2022-004', N'9876500001'),
    (N'Sneha', N'Iyer', N'DL-KA-2022-005', N'9876500002'),
    (N'Vikram', N'Reddy', N'DL-TS-2022-006', N'9876500003'),
    (N'Divya', N'Menon', N'DL-MH-2022-007', N'9876500004'),
    (N'Ajay', N'Singh', N'DL-DL-2022-008', N'9876500005'),
    (N'Meera', N'Nair', N'DL-KL-2022-009', N'9876500006'),
    (N'Rohit', N'Patel', N'DL-GJ-2022-010', N'9876500007');

    ------------------------------------------------
    -- 3. VEHICLE: Add 7 records (Total = 10)
    ------------------------------------------------
    INSERT INTO Vehicle
        (PlateNumber, Category, Make, Model,
         Mileage, BranchID, Status)
    VALUES
    (N'MH 01 GH 1111', N'Sedan', N'Honda', N'City', 18000, 4, N'Available'),
    (N'DL 02 IJ 2222', N'SUV', N'Tata', N'Harrier', 22000, 5, N'Available'),
    (N'MH 03 KL 3333', N'Van', N'Maruti', N'Eeco', 35000, 6, N'Available'),
    (N'KL 04 MN 4444', N'Truck', N'Ashok Leyland', N'Dost', 50000, 7, N'Available'),
    (N'TN 05 OP 5555', N'Sedan', N'Maruti', N'Dzire', 15000, 8, N'Available'),
    (N'KA 06 QR 6666', N'SUV', N'Kia', N'Seltos', 28000, 9, N'Available'),
    (N'WB 07 ST 7777', N'Van', N'Tata', N'Ace', 42000, 10, N'Available');

    ------------------------------------------------
    -- 4. RENTAL: Add 198 records (Total = 200)
    -- Existing vehicle/customer IDs: 1 to 10
    ------------------------------------------------
    ;WITH Numbers AS
    (
        SELECT TOP (198)
            ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
        FROM sys.all_objects AS a
        CROSS JOIN sys.all_objects AS b
    )
    INSERT INTO Rental
        (VehicleID, CustomerID, StartDate,
         ExpectedReturnDate, ActualReturnDate, DailyRate)
    SELECT
        ((n - 1) % 10) + 1,
        ((n + 2) % 10) + 1,
        DATEADD(DAY, n % 60, CONVERT(date, '2026-01-01')),
        DATEADD(DAY, 3 + (n % 8),
            DATEADD(DAY, n % 60, CONVERT(date, '2026-01-01'))),
        CASE
            WHEN n % 3 = 0 THEN NULL
            ELSE DATEADD(DAY, 3 + (n % 8),
                DATEADD(DAY, n % 60, CONVERT(date, '2026-01-01')))
        END,
        1500.00 + ((n % 5) * 500.00)
    FROM Numbers;

    ------------------------------------------------
    -- 5. MAINTENANCELOG: Add 8 records (Total = 10)
    ------------------------------------------------
    INSERT INTO MaintenanceLog
        (VehicleID, ServiceDate, Description, Cost)
    VALUES
    (2, '2026-12-05', N'Engine inspection', 6500.00),
    (3, '2026-12-06', N'Brake pad replacement', 3200.00),
    (4, '2026-12-07', N'General servicing', 5000.00),
    (5, '2026-12-08', N'Tyre alignment', 1800.00),
    (6, '2026-12-09', N'Battery replacement', 4500.00),
    (7, '2026-12-10', N'Oil filter replacement', 2200.00),
    (8, '2026-12-11', N'Clutch inspection', 3800.00),
    (9, '2026-12-12', N'Engine oil replacement', 2900.00);

    ------------------------------------------------
    -- 6. INVOICE: Add 8 records (Total = 10)
    ------------------------------------------------
    INSERT INTO Invoice
        (RentalID, TotalAmount, LateFee, IssuedDate)
    VALUES
    (3, 8500.00, 0.00, '2026-12-09'),
    (4, 9500.00, 500.00, '2026-12-10'),
    (5, 7500.00, 0.00, '2026-12-11'),
    (6, 11000.00, 250.00, '2026-12-12'),
    (7, 6500.00, 0.00, '2026-12-13'),
    (8, 12500.00, 750.00, '2026-12-14'),
    (9, 9000.00, 0.00, '2026-12-15'),
    (10, 10500.00, 300.00, '2026-12-16');

    COMMIT TRANSACTION;

    PRINT 'Additional FleetFlow sample data inserted successfully.';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO
