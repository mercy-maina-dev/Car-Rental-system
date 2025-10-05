#Car Rental Management System;

This database is built to keep all essential information organized for a car rental business, covering cars, customers, bookings, payments, insurance, locations, reservations, and maintenance.

## It includes;

.Car: Details about each car such as model, manufacturer, year, color, rental rate, and availability.
.Customer: Contact and personal details of customers.
.Booking: Records of car rentals including rental periods and total charges.
.Payment: Payment information linked to each booking.
.Insurance: Insurance policies for the cars.
.Location:Places where cars are stored or rented from.
.Reservation: Temporary holds on cars before they are booked.
.Maintenance :Service and repair history of the cars.

###How to Use

. Set up a new database in your SQL Server.
. Run the schema.sql script to create all tables.
. Run the insert_data.sql script to add sample data.
. Use the queries in queries.sql to fetch, update, or delete data as needed.

#### example queries;

- List all available cars:
  `sql
  SELECT * FROM Car WHERE Availability = 1;

  -Deleting a reservation record:
DELETE FROM Reservation WHERE ReservationID = 3;

-Show bookings with customer and car details:
SELECT b.BookingID, c.FirstName, c.LastName, car.CarModel, b.RentalStartDate, b.RentalEndDate
FROM Booking b
JOIN Customer c ON b.CustomerID = c.CustomerID
JOIN Car car ON b.CarID = car.CarID;
