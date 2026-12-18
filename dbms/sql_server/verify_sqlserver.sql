-- FleetFlowDB - SQL Server verification (Sprint 1, S1-T5)
-- Run after schema_sqlserver.sql and sample_data_sqlserver.sql.

USE FleetFlowDB;
GO


SELECT 'Branche' AS TableName, COUNT(*) AS TotalRows FROM Branche
UNION ALL
SELECT 'Vehicle', COUNT(*) FROM Vehicle
UNION ALL
SELECT 'Customer', COUNT(*) FROM Customer
UNION ALL
SELECT 'Rental', COUNT(*) FROM Rental
UNION ALL
SELECT 'MaintenanceLog', COUNT(*) FROM MaintenanceLog
UNION ALL
SELECT 'Invoice', COUNT(*) FROM Invoice
ORDER BY TableName;
GO

-- Rental join proof
SELECT
    c.FirstName,
    v.PlateNumber,
    r.DailyRate
FROM Rental AS r
INNER JOIN Customer AS c ON r.CustomerID = c.CustomerID
INNER JOIN Vehicle AS v ON r.VehicleID = v.VehicleID;
GO

-- Constraint checks. Uncomment one invalid statement at a time; each must fail.
-- Valid default check: Mileage and Status should come back as 0 and 'Available'.
INSERT INTO Vehicle (PlateNumber) VALUES (N'TS 09 ZZ 0000');
SELECT
    VehicleID,
    PlateNumber,
    Mileage,
    Status
FROM Vehicle
WHERE PlateNumber = N'TS 09 ZZ 0000';

-- UNIQUE violation: duplicate PlateNumber.
INSERT INTO Vehicle (PlateNumber) VALUES (N'TN 01 AB 1234');

-- CHECK violation: negative DailyRate.
INSERT INTO Rental (VehicleID, CustomerID, StartDate, ExpectedReturnDate, DailyRate)
VALUES (1, 1, '2026-12-01', '2026-12-05', -100.00);


-- FOREIGN KEY violation: no VehicleID 999.
INSERT INTO Rental (VehicleID, CustomerID, StartDate, ExpectedReturnDate, DailyRate)
VALUES (999, 1, '2026-12-01', '2026-12-05', 100.00);


-- Default check: LateFee should come back as 0.
INSERT INTO Invoice (RentalID, TotalAmount, IssuedDate)
VALUES (1, 500.00, '2026-12-10');
GO


SELECT
    InvoiceID,
    RentalID,
    TotalAmount,
    LateFee,
    IssuedDate
FROM Invoice
WHERE RentalID = 1
  AND TotalAmount = 500.00
  AND IssuedDate = '2026-12-10';

