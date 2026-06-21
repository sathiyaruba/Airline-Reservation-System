create database Airline;
use Airline;

CREATE TABLE Airlines(
airline_id INT PRIMARY KEY AUTO_INCREMENT,
airline_name VARCHAR(100),
country VARCHAR(50)
);

CREATE TABLE Airports(
airport_id INT PRIMARY KEY AUTO_INCREMENT,
airport_name VARCHAR(100),
city VARCHAR(50),
country VARCHAR(50)
);

CREATE TABLE Flights(
flight_id INT PRIMARY KEY AUTO_INCREMENT,
flight_number VARCHAR(20),
airline_id INT,
source_airport INT,
destination_airport INT,
departure_time DATETIME,
arrival_time DATETIME,
FOREIGN KEY (airline_id) REFERENCES Airlines(airline_id)
);

CREATE TABLE Passengers(
passenger_id INT PRIMARY KEY AUTO_INCREMENT,
first_name VARCHAR(50),
last_name VARCHAR(50),
gender VARCHAR(10),
phone VARCHAR(15),
email VARCHAR(100)
);

CREATE TABLE Aircraft(
aircraft_id INT PRIMARY KEY AUTO_INCREMENT,
model_name VARCHAR(50),
capacity INT
);

CREATE TABLE Seats(
seat_id INT PRIMARY KEY AUTO_INCREMENT,
aircraft_id INT,
seat_number VARCHAR(10),
seat_class VARCHAR(20),
FOREIGN KEY (aircraft_id) REFERENCES Aircraft(aircraft_id)
);

CREATE TABLE Booking(
booking_id INT PRIMARY KEY AUTO_INCREMENT,
passenger_id INT,
flight_id INT,
booking_date DATE,
status VARCHAR(20),
FOREIGN KEY(passenger_id) REFERENCES Passengers(passenger_id),
FOREIGN KEY(flight_id) REFERENCES Flights(flight_id)
);

CREATE TABLE Tickets(
ticket_id INT PRIMARY KEY AUTO_INCREMENT,
booking_id INT,
ticket_price DECIMAL(10,2),
issue_date DATE,
FOREIGN KEY(booking_id) REFERENCES Booking(booking_id)
);

CREATE TABLE Payments(
payment_id INT PRIMARY KEY AUTO_INCREMENT,
booking_id INT,
amount DECIMAL(10,2),
payment_method VARCHAR(20),
payment_date DATE,
FOREIGN KEY(booking_id) REFERENCES Booking(booking_id)
);

CREATE TABLE Cancellation(
cancel_id INT PRIMARY KEY AUTO_INCREMENT,
booking_id INT,
cancel_date DATE,
refund_amount DECIMAL(10,2),
FOREIGN KEY(booking_id) REFERENCES Booking(booking_id)
);

CREATE TABLE Crew(
crew_id INT PRIMARY KEY AUTO_INCREMENT,
crew_name VARCHAR(100),
role VARCHAR(50)
);

CREATE TABLE Flight_Crew(
id INT PRIMARY KEY AUTO_INCREMENT,
flight_id INT,
crew_id INT,
FOREIGN KEY(flight_id) REFERENCES Flights(flight_id),
FOREIGN KEY(crew_id) REFERENCES Crew(crew_id)
);

CREATE TABLE Flight_Status(
status_id INT PRIMARY KEY AUTO_INCREMENT,
flight_id INT,
status VARCHAR(30),
FOREIGN KEY(flight_id) REFERENCES Flights(flight_id)
);

CREATE TABLE Luggage(
luggage_id INT PRIMARY KEY AUTO_INCREMENT,
passenger_id INT,
weight DECIMAL(5,2),
FOREIGN KEY(passenger_id) REFERENCES Passengers(passenger_id)
);

CREATE TABLE Feedback(
feedback_id INT PRIMARY KEY AUTO_INCREMENT,
passenger_id INT,
rating INT,
comments VARCHAR(255),
FOREIGN KEY(passenger_id) REFERENCES Passengers(passenger_id)
);

INSERT INTO Airlines(airline_name,country) VALUES
('IndiGo','India'),
('Air India','India'),
('SpiceJet','India'),
('Emirates','UAE'),
('Qatar Airways','Qatar');

INSERT INTO Airports(airport_name,city,country) VALUES
('Chennai Airport','Chennai','India'),
('Bangalore Airport','Bangalore','India'),
('Delhi Airport','Delhi','India'),
('Dubai Airport','Dubai','UAE'),
('Doha Airport','Doha','Qatar');

INSERT INTO Aircraft(model_name,capacity) VALUES
('Airbus A320',180),
('Boeing 737',190),
('Airbus A321',220),
('Boeing 777',350),
('Airbus A380',500);

INSERT INTO Passengers(first_name,last_name,gender,phone,email) VALUES
('Ravi','Kumar','Male','9876543210','ravi@gmail.com'),
('Priya','S','Female','9876543211','priya@gmail.com'),
('Arun','M','Male','9876543212','arun@gmail.com'),
('Divya','K','Female','9876543213','divya@gmail.com'),
('Karthik','R','Male','9876543214','karthik@gmail.com'),
('Meena','T','Female','9876543215','meena@gmail.com'),
('Vijay','P','Male','9876543216','vijay@gmail.com'),
('Anu','L','Female','9876543217','anu@gmail.com'),
('Suresh','D','Male','9876543218','suresh@gmail.com'),
('Nila','V','Female','9876543219','nila@gmail.com');

INSERT INTO Flights
(flight_number,airline_id,source_airport,destination_airport,departure_time,arrival_time)
VALUES
('AI101',1,1,2,'2026-07-01 08:00:00','2026-07-01 09:00:00'),
('AI102',2,2,3,'2026-07-01 10:00:00','2026-07-01 12:00:00'),
('AI103',3,3,1,'2026-07-01 14:00:00','2026-07-01 16:00:00'),
('AI104',4,1,4,'2026-07-02 09:00:00','2026-07-02 13:00:00'),
('AI105',5,1,5,'2026-07-02 11:00:00','2026-07-02 15:00:00'),
('AI106',1,2,4,'2026-07-03 07:00:00','2026-07-03 11:00:00'),
('AI107',2,3,5,'2026-07-03 09:00:00','2026-07-03 13:00:00'),
('AI108',3,1,3,'2026-07-04 06:00:00','2026-07-04 08:00:00'),
('AI109',4,2,5,'2026-07-04 12:00:00','2026-07-04 16:00:00'),
('AI110',5,5,1,'2026-07-05 18:00:00','2026-07-05 22:00:00');

INSERT INTO Booking(passenger_id,flight_id,booking_date,status) VALUES
(1,1,'2026-06-20','Confirmed'),
(2,2,'2026-06-20','Confirmed'),
(3,3,'2026-06-20','Cancelled'),
(4,4,'2026-06-20','Confirmed'),
(5,5,'2026-06-20','Confirmed'),
(6,6,'2026-06-20','Confirmed'),
(7,7,'2026-06-20','Cancelled'),
(8,8,'2026-06-20','Confirmed'),
(9,9,'2026-06-20','Confirmed'),
(10,10,'2026-06-20','Confirmed');

SELECT * FROM Passengers;
SELECT * FROM Flights;
SELECT * FROM Airlines;
SELECT * FROM Airports;
SELECT * FROM Booking;

SELECT first_name,email FROM Passengers;

SELECT * FROM Flights
WHERE source_airport=1;

SELECT * FROM Booking
WHERE status='Confirmed';

SELECT * FROM Booking
WHERE status='Cancelled';

SELECT COUNT(*) FROM Passengers;

SELECT COUNT(*) FROM Flights;

SELECT AVG(ticket_price) FROM Tickets;

SELECT MAX(ticket_price) FROM Tickets;

SELECT MIN(ticket_price) FROM Tickets;

SELECT SUM(amount) FROM Payments;

SELECT gender,COUNT(*) FROM Passengers
GROUP BY gender;

SELECT airline_id,COUNT(*) FROM Flights
GROUP BY airline_id;

SELECT * FROM Flights
ORDER BY departure_time;

SELECT * FROM Passengers
ORDER BY first_name;

SELECT * FROM Tickets
ORDER BY ticket_price DESC;

SELECT p.first_name,b.booking_id
FROM Passengers p
JOIN Booking b
ON p.passenger_id=b.passenger_id;

SELECT p.first_name,f.flight_number
FROM Passengers p
JOIN Booking b
ON p.passenger_id=b.passenger_id
JOIN Flights f
ON b.flight_id=f.flight_id;

SELECT flight_number
FROM Flights
WHERE departure_time>'2026-07-01';

SELECT DISTINCT status
FROM Booking;

SELECT * FROM Passengers
WHERE first_name LIKE 'A%';

SELECT * FROM Flights
LIMIT 5;

SELECT p.first_name,t.ticket_price
FROM Passengers p
JOIN Booking b ON p.passenger_id=b.passenger_id
JOIN Tickets t ON b.booking_id=t.booking_id;

SELECT COUNT(*)
FROM Cancellation;

SELECT AVG(amount)
FROM Payments;

SELECT booking_id
FROM Payments
WHERE amount>5000;

SELECT rating
FROM Feedback
ORDER BY rating DESC;

SELECT crew_name
FROM Crew
WHERE role='Pilot';