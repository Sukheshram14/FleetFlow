USE FleetFlowDB;

INSERT INTO Branche (BranchName, City) VALUES
('FleetFlow Chennai', 'Chennai'),
('FleetFlow Bengaluru', 'Bengaluru'),
('FleetFlow Hyderabad', 'Hyderabad');

INSERT INTO Vehicle (PlateNumber, Category, Make, Model, Mileage, BranchID, Status) VALUES
('TN 01 AB 1234', 'Sedan', 'Toyota', 'Corolla', 25000, 1, 'Available'),
('KA 02 CD 5678', 'SUV', 'Hyundai', 'Creta', 31000, 2, 'Rented'),
('TS 03 EF 9012', 'Van', 'Mahindra', 'Bolero', 45000, 3, 'Maintenance');

INSERT INTO Customer (FirstName, LastName, LicenseNumber, Phone) VALUES
('Arun', 'Kumar', 'DL-TN-2020-001', '9876543210'),
('Priya', 'Sharma', 'DL-KA-2019-002', '9123456780'),
('Rahul', 'Verma', 'DL-TS-2021-003', '9988776655');

INSERT INTO Rental (VehicleID, CustomerID, StartDate, ExpectedReturnDate, ActualReturnDate, DailyRate) VALUES
(1, 1, '2026-12-01', '2026-12-05', '2026-12-04', 2500.00),
(2, 2, '2026-12-03', '2026-12-08', NULL, 3500.00);

INSERT INTO MaintenanceLog (VehicleID, ServiceDate, Description, Cost) VALUES
(3, '2026-12-02', 'Oil change and brake inspection', 4500.00),
(1, '2026-11-20', 'Tyre replacement', 12000.00);

INSERT INTO Invoice (RentalID, TotalAmount, LateFee, IssuedDate) VALUES
(1, 10000.00, 0.00, '2026-12-04'),
(2, 17500.00, 500.00, '2026-12-08');