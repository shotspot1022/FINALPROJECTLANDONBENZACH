/*
Team: Bay Breeze
Members: Landon, Zach, Ben
Date: 2026-12-12
Changes since M2:
- Split Rental ID+EquipmentID into RentalID and EquipmentID.
- Fixed '-' / missing CustomerID, DamageFee, and ReturnedTime values.
- Fixed broken R-0019 equipment value to P-02.
*/

DROP DATABASE IF EXISTS Bay_Breeze_rentals;
CREATE DATABASE Bay_Breeze_rentals;
USE Bay_Breeze_rentals;

CREATE TABLE Category (
    CategoryID VARCHAR(10) NOT NULL,
    CategoryName VARCHAR(50) NOT NULL,
    CONSTRAINT PK_Category PRIMARY KEY (CategoryID),
    CONSTRAINT UQ_Category_Name UNIQUE (CategoryName)
);

CREATE TABLE Location (
    LocationID VARCHAR(10) NOT NULL,
    LocationName VARCHAR(100) NOT NULL,
    PhoneNumber VARCHAR(20) NOT NULL,
    CONSTRAINT PK_Location PRIMARY KEY (LocationID),
    CONSTRAINT UQ_Location_Name UNIQUE (LocationName)
);

CREATE TABLE Employee (
    EmployeeID VARCHAR(10) NOT NULL,
    EmployeeName VARCHAR(100) NOT NULL,
    CONSTRAINT PK_Employee PRIMARY KEY (EmployeeID)
);

CREATE TABLE Customer (
    CustomerID VARCHAR(10) NOT NULL,
    CustomerName VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Email VARCHAR(120) NOT NULL,
    WaiverSigned DATE NULL,
    CONSTRAINT PK_Customer PRIMARY KEY (CustomerID),
    CONSTRAINT UQ_Customer_Email UNIQUE (Email)
);

CREATE TABLE Model (
    ModelID VARCHAR(10) NOT NULL,
    ModelName VARCHAR(100) NOT NULL,
    HourlyRate DECIMAL(8, 2) NOT NULL,
    CategoryID VARCHAR(10) NOT NULL,
    CONSTRAINT PK_Model PRIMARY KEY (ModelID),
    CONSTRAINT FK_Model_Category FOREIGN KEY (CategoryID)
        REFERENCES Category (CategoryID)
);

CREATE TABLE Equipment (
    EquipmentID VARCHAR(10) NOT NULL,
    ModelID VARCHAR(10) NOT NULL,
    LocationID VARCHAR(10) NOT NULL,
    CONSTRAINT PK_Equipment PRIMARY KEY (EquipmentID),
    CONSTRAINT FK_Equipment_Model FOREIGN KEY (ModelID)
        REFERENCES Model (ModelID),
    CONSTRAINT FK_Equipment_Location FOREIGN KEY (LocationID)
        REFERENCES Location (LocationID)
);

CREATE TABLE Maintenance (
    MaintenanceID VARCHAR(10) NOT NULL,
    EquipmentID VARCHAR(10) NOT NULL,
    MaintenanceDate DATE NOT NULL,
    Cost DECIMAL(8, 2) NOT NULL,
    CONSTRAINT PK_Maintenance PRIMARY KEY (MaintenanceID),
    CONSTRAINT FK_Maintenance_Equipment FOREIGN KEY (EquipmentID)
        REFERENCES Equipment (EquipmentID)
);

CREATE TABLE Rental (
    RentalID VARCHAR(10) NOT NULL,
    CustomerID VARCHAR(10) NOT NULL,
    EmployeeID VARCHAR(10) NOT NULL,
    TimeOut TIME NOT NULL,
    RentalDate DATE NOT NULL,
    CONSTRAINT PK_Rental PRIMARY KEY (RentalID),
    CONSTRAINT FK_Rental_Customer FOREIGN KEY (CustomerID)
        REFERENCES Customer (CustomerID),
    CONSTRAINT FK_Rental_Employee FOREIGN KEY (EmployeeID)
        REFERENCES Employee (EmployeeID)
);

CREATE TABLE RentalLine (
    RentalID VARCHAR(10) NOT NULL,
    EquipmentID VARCHAR(10) NOT NULL,
    DamageFee DECIMAL(8, 2) NOT NULL DEFAULT 0.00,
    ReturnedTime TIME NULL,
    CONSTRAINT PK_RentalLine PRIMARY KEY (RentalID, EquipmentID),
    CONSTRAINT FK_RentalLine_Rental FOREIGN KEY (RentalID)
        REFERENCES Rental (RentalID),
    CONSTRAINT FK_RentalLine_Equipment FOREIGN KEY (EquipmentID)
        REFERENCES Equipment (EquipmentID)
);

INSERT INTO Category (CategoryID, CategoryName) VALUES
('C-01', 'Bike'),
('C-02', 'Kayak'),
('C-03', 'Paddle Board');

INSERT INTO Location (LocationID, LocationName, PhoneNumber) VALUES
('L-01', 'Dominion Park', '506-672-8834'),
('L-02', 'Market Slip', '506-632-5570'),
('L-03', 'Rockwood Park', '506-658-2021');

INSERT INTO Employee (EmployeeID, EmployeeName) VALUES
('E-0001', 'Dana LeClair'),
('E-0002', 'Priya Shah'),
('E-0003', 'Tom Beckett'),
('E-0004', 'Owen Sutherland'),
('E-0005', 'Sam Cormier'),
('E-0006', 'Avery Doucet'),
('E-0007', 'Noah Melanson'),
('E-0008', 'Lena Frost');

INSERT INTO Customer (CustomerID, CustomerName, Phone, Email, WaiverSigned) VALUES
('C-0001', 'Liam O''Toole', '506-645-3388', 'liam.otoole@gmail.com', '2026-05-13'),
('C-0002', 'Sue Arsenault', '506-653-6120', 'sue.arsenault@gmail.com', '2026-05-16'),
('C-0003', 'Helen Wu', '506-647-3308', 'helen.wu@unb.ca', NULL),
('C-0004', 'Devon Richard', '506-649-5511', 'devon.richard@gmail.com', '2026-05-15'),
('C-0005', 'Marc LeBlanc', '506-652-4410', 'marc.leblanc@gmail.com', '2026-05-02'),
('C-0006', 'Ravi Patel', '506-644-9012', 'ravi.patel@gmail.com', '2026-06-01'),
('C-0007', 'Jenn MacDonald', '506-648-1177', 'jmacdonald@outlook.com', '2026-05-02'),
('C-0008', 'Pat Gallant', '506-650-7745', 'pgallant@hotmail.com', '2026-05-23'),
('C-0009', 'Cody Steeves', '506-643-2251', 'codysteeves99@gmail.com', '2026-05-16'),
('C-0010', 'Fatima Rahman', '506-651-8092', 'f.rahman@gmail.com', '2026-05-09'),
('C-0011', 'Bill Chisholm', '506-654-1902', 'bchisholm@bellaliant.net', '2026-07-11'),
('C-0012', 'Amara Okafor', '506-642-8830', 'amara.okafor@gmail.com', '2026-07-04'),
('C-0013', 'Grace Nakamura', '506-646-2277', 'gnakamura@gmail.com', '2026-06-20');

INSERT INTO Model (ModelID, ModelName, HourlyRate, CategoryID) VALUES
('M-01', 'Giant Escape 3', 12.00, 'C-01'),
('M-02', 'Trek FX 2', 14.00, 'C-01'),
('M-03', 'Norco Indie 3', 13.00, 'C-01'),
('M-04', 'Trek Marlin 5', 17.00, 'C-01'),
('M-05', 'Pelican Argo 100', 15.00, 'C-02'),
('M-06', 'Old Town Loon 106', 18.00, 'C-02'),
('M-07', 'Delta 12.10 Tandem', 24.00, 'C-02'),
('M-08', 'BOTE Breeze 10''8', 16.00, 'C-03'),
('M-09', 'Red Paddle Ride 10''6', 20.00, 'C-03');

INSERT INTO Equipment (EquipmentID, ModelID, LocationID) VALUES
('B-01', 'M-01', 'L-02'),
('B-02', 'M-01', 'L-01'),
('B-03', 'M-01', 'L-03'),
('B-04', 'M-02', 'L-02'),
('B-05', 'M-02', 'L-01'),
('B-06', 'M-03', 'L-03'),
('B-07', 'M-03', 'L-02'),
('B-08', 'M-04', 'L-01'),
('K-01', 'M-05', 'L-03'),
('K-02', 'M-05', 'L-02'),
('K-03', 'M-06', 'L-01'),
('K-04', 'M-06', 'L-03'),
('K-05', 'M-07', 'L-02'),
('K-06', 'M-07', 'L-01'),
('P-01', 'M-08', 'L-03'),
('P-02', 'M-08', 'L-02'),
('P-03', 'M-09', 'L-01'),
('P-04', 'M-09', 'L-03');

INSERT INTO Rental (RentalID, CustomerID, EmployeeID, TimeOut, RentalDate) VALUES
('R-0001', 'C-0001', 'E-0001', '17:00:00', '2026-05-15'),
('R-0002', 'C-0002', 'E-0002', '11:15:00', '2026-05-18'),
('R-0003', 'C-0003', 'E-0003', '16:45:00', '2026-05-22'),
('R-0004', 'C-0004', 'E-0004', '12:30:00', '2026-05-25'),
('R-0005', 'C-0005', 'E-0002', '11:45:00', '2026-05-28'),
('R-0006', 'C-0001', 'E-0005', '11:00:00', '2026-06-01'),
('R-0007', 'C-0007', 'E-0002', '09:45:00', '2026-06-05'),
('R-0008', 'C-0008', 'E-0002', '17:45:00', '2026-06-07'),
('R-0009', 'C-0007', 'E-0006', '12:30:00', '2026-06-11'),
('R-0010', 'C-0008', 'E-0007', '11:45:00', '2026-06-14'),
('R-0011', 'C-0007', 'E-0004', '17:00:00', '2026-06-17'),
('R-0012', 'C-0005', 'E-0006', '09:45:00', '2026-06-21'),
('R-0013', 'C-0006', 'E-0002', '12:30:00', '2026-06-25'),
('R-0014', 'C-0007', 'E-0001', '11:30:00', '2026-06-28'),
('R-0015', 'C-0005', 'E-0006', '11:15:00', '2026-07-02'),
('R-0016', 'C-0009', 'E-0004', '17:00:00', '2026-07-04'),
('R-0017', 'C-0010', 'E-0001', '10:45:00', '2026-07-08'),
('R-0018', 'C-0011', 'E-0006', '13:30:00', '2026-07-11'),
('R-0019', 'C-0007', 'E-0001', '13:00:00', '2026-07-14'),
('R-0020', 'C-0009', 'E-0005', '10:15:00', '2026-07-19'),
('R-0021', 'C-0010', 'E-0004', '13:00:00', '2026-07-21'),
('R-0022', 'C-0005', 'E-0002', '11:15:00', '2026-07-25'),
('R-0023', 'C-0001', 'E-0004', '16:45:00', '2026-07-28'),
('R-0024', 'C-0007', 'E-0003', '09:30:00', '2026-08-01'),
('R-0025', 'C-0012', 'E-0005', '14:00:00', '2026-08-05'),
('R-0026', 'C-0013', 'E-0008', '14:00:00', '2026-08-08'),
('R-0027', 'C-0001', 'E-0006', '11:15:00', '2026-08-10'),
('R-0028', 'C-0007', 'E-0003', '17:45:00', '2026-08-14'),
('R-0029', 'C-0008', 'E-0007', '11:00:00', '2026-08-18'),
('R-0030', 'C-0009', 'E-0006', '10:00:00', '2026-08-20'),
('R-0031', 'C-0011', 'E-0001', '16:00:00', '2026-08-25'),
('R-0032', 'C-0006', 'E-0004', '12:00:00', '2026-08-27'),
('R-0033', 'C-0005', 'E-0004', '13:15:00', '2026-08-31'),
('R-0034', 'C-0002', 'E-0003', '14:45:00', '2026-09-03'),
('R-0035', 'C-0008', 'E-0004', '12:30:00', '2026-09-06'),
('R-0036', 'C-0007', 'E-0007', '12:30:00', '2026-09-10'),
('R-0037', 'C-0004', 'E-0003', '12:30:00', '2026-09-14'),
('R-0038', 'C-0013', 'E-0008', '09:00:00', '2026-09-17'),
('R-0039', 'C-0009', 'E-0006', '09:45:00', '2026-09-20'),
('R-0040', 'C-0007', 'E-0007', '12:15:00', '2026-09-23');

INSERT INTO Maintenance (MaintenanceID, EquipmentID, MaintenanceDate, Cost) VALUES
('MT-0001', 'B-02', '2026-05-15', 25.00),
('MT-0002', 'B-01', '2026-05-22', 10.00),
('MT-0003', 'P-02', '2026-05-22', 25.00),
('MT-0004', 'P-03', '2026-05-25', 25.00),
('MT-0005', 'K-02', '2026-06-05', 25.00),
('MT-0006', 'P-04', '2026-06-11', 25.00),
('MT-0007', 'P-01', '2026-06-21', 25.00),
('MT-0008', 'P-03', '2026-06-28', 10.00),
('MT-0009', 'K-04', '2026-07-19', 25.00),
('MT-0010', 'K-06', '2026-07-21', 15.00),
('MT-0011', 'P-02', '2026-07-21', 25.00),
('MT-0012', 'P-02', '2026-08-18', 10.00),
('MT-0013', 'B-05', '2026-08-27', 15.00),
('MT-0014', 'B-05', '2026-08-31', 10.00),
('MT-0015', 'B-08', '2026-08-31', 25.00),
('MT-0016', 'K-03', '2026-09-06', 15.00),
('MT-0017', 'K-02', '2026-09-10', 25.00);

INSERT INTO RentalLine (RentalID, EquipmentID, DamageFee, ReturnedTime) VALUES
('R-0001', 'B-02', 25.00, '19:00:00'),
('R-0002', 'K-02', 0.00, '15:00:00'),
('R-0003', 'P-02', 25.00, '19:25:00'),
('R-0003', 'B-01', 10.00, '17:55:00'),
('R-0004', 'P-03', 25.00, '13:30:00'),
('R-0004', 'K-03', 0.00, '14:40:00'),
('R-0004', 'K-06', 0.00, '16:40:00'),
('R-0004', 'B-08', 0.00, '15:10:00'),
('R-0005', 'K-05', 0.00, '13:55:00'),
('R-0006', 'P-01', 0.00, '12:20:00'),
('R-0007', 'K-02', 25.00, '10:45:00'),
('R-0007', 'B-07', 0.00, '11:45:00'),
('R-0008', 'B-04', 0.00, '21:25:00'),
('R-0008', 'P-02', 0.00, '19:55:00'),
('R-0009', 'B-03', 0.00, '13:40:00'),
('R-0009', 'P-04', 25.00, '14:50:00'),
('R-0010', 'P-02', 0.00, '15:25:00'),
('R-0010', 'K-02', 0.00, '13:05:00'),
('R-0011', 'K-06', 0.00, '21:00:00'),
('R-0011', 'P-03', 0.00, '18:10:00'),
('R-0011', 'B-08', 0.00, '21:00:00'),
('R-0012', 'P-01', 25.00, '14:05:00'),
('R-0012', 'K-04', 0.00, '12:25:00'),
('R-0013', 'K-05', 0.00, '15:50:00'),
('R-0014', 'P-03', 10.00, '15:30:00'),
('R-0015', 'K-04', 0.00, '14:25:00'),
('R-0016', 'B-08', 0.00, '19:10:00'),
('R-0016', 'B-02', 0.00, '20:00:00'),
('R-0016', 'K-03', 0.00, '21:00:00'),
('R-0017', 'P-03', 0.00, '14:05:00'),
('R-0017', 'K-03', 0.00, '12:55:00'),
('R-0018', 'P-04', 0.00, '17:40:00'),
('R-0019', 'P-02', 0.00, '14:00:00'),
('R-0020', 'P-01', 0.00, '12:35:00'),
('R-0020', 'K-04', 25.00, '12:15:00'),
('R-0020', 'P-04', 0.00, '14:35:00'),
('R-0021', 'P-03', 0.00, '16:00:00'),
('R-0021', 'K-06', 15.00, '15:00:00'),
('R-0022', 'P-02', 0.00, '13:15:00'),
('R-0023', 'K-06', 0.00, '20:25:00'),
('R-0024', 'P-02', 25.00, '11:50:00'),
('R-0025', 'P-04', 0.00, '16:10:00'),
('R-0026', 'B-03', 0.00, '16:00:00'),
('R-0027', 'K-01', 0.00, '13:35:00'),
('R-0027', 'P-01', 0.00, '14:55:00'),
('R-0027', 'B-03', 0.00, '13:55:00'),
('R-0028', 'K-02', 0.00, '19:45:00'),
('R-0028', 'B-01', 0.00, '19:25:00'),
('R-0029', 'K-02', 10.00, '15:10:00'),
('R-0029', 'P-02', 0.00, '12:10:00'),
('R-0030', 'K-04', 0.00, '11:10:00'),
('R-0031', 'B-02', 0.00, '20:10:00'),
('R-0032', 'B-05', 15.00, '14:40:00'),
('R-0032', 'B-08', 0.00, '13:20:00'),
('R-0032', 'B-02', 0.00, '16:00:00'),
('R-0033', 'K-03', 0.00, '14:35:00'),
('R-0033', 'B-05', 10.00, '16:25:00'),
('R-0033', 'B-08', 25.00, '15:55:00'),
('R-0033', 'P-03', 0.00, '15:15:00'),
('R-0034', 'K-05', 0.00, '17:55:00'),
('R-0034', 'B-04', 0.00, '16:05:00'),
('R-0034', 'P-02', 0.00, '18:45:00'),
('R-0035', 'K-03', 15.00, '15:50:00'),
('R-0036', 'P-02', 0.00, '14:40:00'),
('R-0036', 'K-02', 25.00, '16:10:00'),
('R-0036', 'B-07', 0.00, '15:40:00'),
('R-0037', 'P-02', 0.00, '13:40:00'),
('R-0038', 'P-01', 0.00, NULL),
('R-0038', 'P-04', 0.00, NULL),
('R-0038', 'B-06', 0.00, NULL),
('R-0039', 'K-01', 0.00, NULL),
('R-0039', 'P-01', 0.00, NULL),
('R-0040', 'K-05', 0.00, NULL),
('R-0040', 'B-07', 0.00, NULL),
('R-0040', 'K-02', 0.00, NULL);

SELECT COUNT(*) AS CategoryCount FROM Category;
SELECT COUNT(*) AS LocationCount FROM Location;
SELECT COUNT(*) AS EmployeeCount FROM Employee;
SELECT COUNT(*) AS CustomerCount FROM Customer;
SELECT COUNT(*) AS ModelCount FROM Model;
SELECT COUNT(*) AS EquipmentCount FROM Equipment;
SELECT COUNT(*) AS RentalCount FROM Rental;
SELECT COUNT(*) AS MaintenanceCount FROM Maintenance;
SELECT COUNT(*) AS RentalLineCount FROM RentalLine;