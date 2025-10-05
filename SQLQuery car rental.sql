CREATE DATABASE CAR_RENTALDB;
USE CAR_RENTALDB;
CREATE TABLE Car (
    CarID INT IDENTITY(1,1) PRIMARY KEY,
    CarModel VARCHAR(100) NOT NULL,
    Manufacturer VARCHAR(100) NOT NULL,
    Year varchar(10) NOT NULL,
    Color VARCHAR(50),
    RentalRate DECIMAL(10, 2) NOT NULL,
    Availability varchar 
);

CREATE TABLE Customer (
    CustomerID INT  IDENTITY(1,1) PRIMARY KEY ,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    PhoneNumber VARCHAR(20),
    Address TEXT
);

CREATE TABLE Booking (
    BookingID INT IDENTITY(1,1) PRIMARY KEY ,
    CarID INT,
    CustomerID INT,
    RentalStartDate DATE NOT NULL,
    RentalEndDate DATE NOT NULL,
    TotalAmount DECIMAL(10, 2),
    FOREIGN KEY (CarID) REFERENCES Car(CarID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

CREATE TABLE Payment (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY ,
    BookingID INT,
    PaymentDate DATE NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL,
    PaymentMethod VARCHAR(50),
    FOREIGN KEY (BookingID) REFERENCES Booking(BookingID)
);

CREATE TABLE Insurance (
    InsuranceID INT IDENTITY(1,1) PRIMARY KEY ,
    CarID INT,
    InsuranceProvider VARCHAR(100) NOT NULL,
    PolicyNumber VARCHAR(50) UNIQUE NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    FOREIGN KEY (CarID) REFERENCES Car(CarID)
);

CREATE TABLE Location (
    LocationID INT IDENTITY(1,1) PRIMARY KEY ,
    CarID INT,
    LocationName VARCHAR(100) NOT NULL,
    Address TEXT,
    ContactNumber VARCHAR(20),
    FOREIGN KEY (CarID) REFERENCES Car(CarID)
);

CREATE TABLE Reservation (
    ReservationID INT IDENTITY(1,1) PRIMARY KEY ,
    CarID INT,
    CustomerID INT,
    ReservationDate DATE NOT NULL,
    PickupDate DATE NOT NULL,
    ReturnDate DATE NOT NULL,
    FOREIGN KEY (CarID) REFERENCES Car(CarID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

CREATE TABLE Maintenance (
    MaintenanceID INT IDENTITY(1,1)  PRIMARY KEY ,
    CarID INT,
    MaintenanceDate DATE NOT NULL,
    Description TEXT,
    Cost DECIMAL(10, 2),
    FOREIGN KEY (CarID) REFERENCES Car(CarID)
);

INSERT INTO Car (CarModel, Manufacturer, Year, Color, RentalRate)
VALUES
('Model S', 'Tesla', 2022, 'Black', 150.00),
('Civic', 'Honda', 2021, 'Red', 80.00),
('Corolla', 'Toyota', 2020, 'White', 75.00),
('Mustang', 'Ford', 2023, 'Blue', 180.00),
('CX-5', 'Mazda', 2022, 'Gray', 90.00);


INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address)
VALUES
('Alice', 'Johnson', 'alice.johnson@example.com', '123-456-7890', '123 Elm St, NY'),
('Bob', 'Smith', 'bob.smith@example.com', '234-567-8901', '456 Oak St, CA'),
('Charlie', 'Brown', 'charlie.brown@example.com', '345-678-9012', '789 Pine St, TX'),
('Diana', 'Prince', 'diana.prince@example.com', '456-789-0123', '321 Wonder St, DC'),
('Ethan', 'Hunt', 'ethan.hunt@example.com', '567-890-1234', '987 Spy Ave, MI');

INSERT INTO Booking ( CustomerID, RentalStartDate, RentalEndDate, TotalAmount)
VALUES
( 1, '2025-10-01', '2025-10-05', 600.00),
( 2, '2025-10-03', '2025-10-04', 80.00),
( 3, '2025-10-02', '2025-10-06', 300.00),
( 4, '2025-10-05', '2025-10-10', 900.00),
( 5, '2025-10-07', '2025-10-09', 180.00);


INSERT INTO Payment ( PaymentDate, Amount, PaymentMethod) 
VALUES
( '2025-10-01', 600.00, 'Credit Card'),
( '2025-10-03', 80.00, 'PayPal'),
('2025-10-02', 300.00, 'Cash'),
( '2025-10-05', 900.00, 'Debit Card'),
( '2025-10-07', 180.00, 'Credit Card');


INSERT INTO Insurance (CarID, InsuranceProvider, PolicyNumber, StartDate, EndDate) 
VALUES
(1, 'Allianz', 'POL123456', '2025-01-01', '2025-12-31'),
(2, 'Geico', 'POL789101', '2025-03-01', '2026-02-28'),
(3, 'State Farm', 'POL112233', '2025-06-01', '2026-05-31'),
(4, 'Progressive', 'POL445566', '2025-04-15', '2026-04-14'),
(5, 'Liberty Mutual', 'POL778899', '2025-02-01', '2026-01-31');


INSERT INTO Location (CarID, LocationName, Address, ContactNumber)
VALUES
(1, 'Downtown Branch', '123 Main St, NY', '111-222-3333'),
(2, 'Airport Branch', '456 Airport Rd, CA', '222-333-4444'),
(3, 'Suburban Branch', '789 Suburbia Ave, TX', '333-444-5555'),
(4, 'City Center', '987 Central St, DC', '444-555-6666'),
(5, 'Uptown', '321 Uptown Blvd, MI', '555-666-7777');


INSERT INTO Reservation (CarID, CustomerID, ReservationDate, PickupDate, ReturnDate)
VALUES
(1, 2, '2025-09-30', '2025-10-01', '2025-10-05'),
(2, 3, '2025-10-01', '2025-10-03', '2025-10-04'),
(3, 1, '2025-09-28', '2025-10-02', '2025-10-06'),
(4, 5, '2025-10-04', '2025-10-07', '2025-10-09'),
(5, 4, '2025-10-02', '2025-10-05', '2025-10-10');


INSERT INTO Maintenance (CarID, MaintenanceDate, Description, Cost) 
VALUES
(1, '2025-08-15', 'Oil change and tire rotation', 120.00),
(2, '2025-09-10', 'Brake replacement', 300.00),
(3, '2025-07-20', 'Engine diagnostics', 150.00),
(4, '2025-08-05', 'AC repair', 200.00),
(5, '2025-09-01', 'Battery replacement', 180.00);
SELECT*FROM Car;
SELECT Car.CarModel, Car.Manufacturer, Insurance.InsuranceProvider, Insurance.PolicyNumber
FROM Car
JOIN Insurance ON Car.CarID = Insurance.CarID;

SELECT Reservation.*
FROM Reservation
JOIN Customer ON Reservation.CustomerID = Customer.CustomerID
WHERE Customer.FirstName = 'Alice';

SELECT Car.CarModel, Car.Manufacturer, Insurance.InsuranceProvider, Insurance.PolicyNumber
FROM Car
JOIN Insurance ON Car.CarID = Insurance.CarID;

UPDATE Customer
SET PhoneNumber = '999-888-7777'
WHERE Email = 'alice.johnson@example.com';

UPDATE Payment
SET PaymentMethod = 'Bank Transfer'
WHERE PaymentID = 2;

DELETE FROM Reservation
WHERE ReservationID = 3;

DELETE FROM Car
WHERE CarID = 5;







