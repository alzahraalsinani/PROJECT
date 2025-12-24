create database HOTEL11
use HOTEL11

create table Branches (
B_ID INT PRIMARY KEY,  
BName VARCHAR(100) NOT NULL,
LOCATION VARCHAR(150) NOT NULL,
);
create table Room (
RNumber INT PRIMARY KEY,
Type  VARCHAR(30) NOT NULL,
Nightly_Rate DECIMAL(10,2) NOT NULL, 
B_ID INT,
FOREIGN KEY (B_ID) REFERENCES branches(B_ID),
);
create table Staff (
SID INT PRIMARY KEY,
SName VARCHAR(50),
Job_Title VARCHAR(100)NOT NULL,
Salary INT,
B_ID INT, 
FOREIGN KEY (B_ID) REFERENCES branches(B_ID),
);
create table Customer (
CID INT PRIMARY KEY,
CName VARCHAR(100) NOT NULL,
CPhone VARCHAR(50),
CEmail VARCHAR(80),
);
create table Booking (
BID INT PRIMARY KEY,
CheckIn_date INT NOT NULL,
CheckOut_date INT NOT NULL,
CID INT,
FOREIGN KEY (CID) REFERENCES Customer(CID),
);
create table Room_Booking (
RNumber INT,
B_ID INT,
BID INT,
FOREIGN KEY (RNumber) REFERENCES Room(RNumber),
FOREIGN KEY (B_ID) REFERENCES Branches(B_ID),
FOREIGN KEY (BID) REFERENCES Booking(BID),
);
---------------------------------------------------------------------------------------------------
INSERT INTO Branches (B_ID, BName, LOCATION)
VALUES
(1, 'SAHAM Branch', 'SAHAM'),
(2, 'SOHAR Branch', 'SOHAR'),
(3, 'SUR', 'SUR');
select* from Branches

INSERT INTO Room (RNumber, Type, Nightly_Rate, B_ID)
VALUES
(101, 'Single', 250.00, 1),
(102, 'Double', 400.00, 1),
(201, 'Single', 900.00, 2),
(202, 'Suite', 1200.00, 2),
(301, 'Double',1500.00, 3);
select* from Room

INSERT INTO Staff (SID, SName, Job_Title, Salary, B_ID)
VALUES
(1, 'Ahmed Ali', 'Manager', 8000, 1),
(2, 'Sara Mohammed', 'Receptionist', 4500, 1),
(3, 'Khaled Salem', 'Cleaner', 3000, 2),
(4, 'Noura Hassan', 'Accountant', 6000, 3);
select* from Staff

INSERT INTO Customer (CID, CName, CPhone, CEmail)
VALUES
(1, 'Mohammed Abdullah', '0501234567', 'mohammed@email.com'),
(2, 'Maha Khaled', '0559876543', 'reem@email.com'),
(3, 'Saud Ahmed', '0533332222', 'saud@email.com');
select* from Customer

INSERT INTO Booking (BID, CheckIn_date, CheckOut_date, CID)
VALUES
(1, 20251220, 20251225, 1),
(2, 20260105, 20260110, 2),
(3, 20260201, 20260203, 3);
select* from Booking

INSERT INTO Room_Booking (RNumber, B_ID, BID)
VALUES
(101, 1, 1),
(201, 2, 2),
(301, 3, 3);
select* from  Room_Booking
-----------------------------------------------------------------------------------------------
SELECT *
FROM Customer;

SELECT CName, CPhone, CID
FROM Customer;

SELECT BID, CheckIn_date, CheckOut_date, CID
FROM Booking;

SELECT RNumber, Nightly_Rate AS NightlyRate
FROM Room;

SELECT *
FROM Room
WHERE Nightly_Rate > 1000;

SELECT *
FROM Staff
WHERE Job_Title = 'Receptionist';

SELECT *
FROM Booking
WHERE CheckIn_date =  20251220;

SELECT *
FROM Booking
ORDER BY CheckIn_date DESC;

SELECT
    MAX(Nightly_Rate) AS MaxPrice,
    MIN(Nightly_Rate) AS MinPrice,
    AVG(Nightly_Rate) AS AvgPrice
FROM Room;

SELECT COUNT(*) AS TotalRooms
FROM Room;

SELECT *
FROM Customer
WHERE CName LIKE 'M%';

SELECT *
FROM Room
WHERE Nightly_Rate BETWEEN 800 AND 1500;
-------------------------------------------------------------------------------------------
--1
SELECT b.B_ID, b.BName, s.SName AS Manager_Name
FROM Branches b
JOIN Staff s ON b.B_ID = s.B_ID
WHERE s.Job_Title = 'Manager';
--2
SELECT b.BName, r.RNumber, r.Type, r.Nightly_Rate
FROM Branches b
JOIN Room r ON b.B_ID = r.B_ID;
--3
SELECT c.CID, c.CName, b.BID, b.CheckIn_date, b.CheckOut_date
FROM Customer c
JOIN Booking b ON c.CID = b.CID;
--4
SELECT bk.BID, br.BName, br.LOCATION
FROM Booking bk
JOIN Room_Booking rb ON bk.BID = rb.BID
JOIN Branches br ON rb.B_ID = br.B_ID
WHERE br.LOCATION IN ('Hurghada', 'Sharm El Sheikh');
--5
SELECT *
FROM Room
WHERE Type LIKE 'S%';
--6
SELECT DISTINCT c.CName
FROM Customer c
JOIN Booking b ON c.CID = b.CID
JOIN Room_Booking rb ON b.BID = rb.BID
JOIN Room r ON rb.RNumber = r.RNumber AND rb.B_ID = r.B_ID
WHERE r.Nightly_Rate BETWEEN 1500 AND 2500;
--7
--8
--9
SELECT c.CName, r.RNumber, r.Type
FROM Customer c
JOIN Booking b ON c.CID = b.CID
JOIN Room_Booking rb ON b.BID = rb.BID
JOIN Room r ON rb.RNumber = r.RNumber AND rb.B_ID = r.B_ID
ORDER BY r.Type;
--10
--11
SELECT *
FROM Staff
WHERE Job_Title = 'Manager';
--12
---------------------------------------------------------------------------------------