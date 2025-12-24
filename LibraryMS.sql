CREATE DATABASE LibraryMS;
use LibraryMS;

CREATE TABLE Library (
    LID INT IDENTITY(1,1) PRIMARY KEY,
    LName VARCHAR(100) NOT NULL UNIQUE,
    Location VARCHAR(150) NOT NULL,
    ContactNumber VARCHAR(20) NOT NULL,
    EstablishedYear INT
	);
CREATE TABLE Member (
    MID INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(150) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE,
    PhoneNumber INT NOT NULL,
    MembershipStartDate DATE NOT NULL
);
CREATE TABLE Staff ( 
SID INT IDENTITY(1,1) PRIMARY KEY, 
FullName VARCHAR(150) NOT NULL, 
Position VARCHAR(100) NOT NULL, 
ContactNumber VARCHAR(20) NOT NULL, 
LID INT NOT NULL,

CONSTRAINT FK_Staff_Library
        FOREIGN KEY (LID)
        REFERENCES Library(LID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
CREATE TABLE Book (
    BID INT IDENTITY(1,1) PRIMARY KEY,
    ISBN VARCHAR(20) NOT NULL UNIQUE,
    Title VARCHAR(150) NOT NULL,
    Genre VARCHAR(20) NOT NULL,
    Price DECIMAL(10,2) CHECK (Price > 0),
    AvailabilityStatus BIT DEFAULT 1,
    ShelfLocation VARCHAR(50) NOT NULL,
    LID INT NOT NULL,

    CONSTRAINT FK_Book_Library
        FOREIGN KEY (LID)
        REFERENCES Library(LID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT CHK_Book_Genre
        CHECK (Genre IN ('Fiction', 'Non-fiction', 'Reference', 'Children'))
);
CREATE TABLE Reviews (
    RID INT IDENTITY(1,1) PRIMARY KEY,
    Rating INT NOT NULL,
    Comments VARCHAR(255) DEFAULT 'No comments' NOT NULL,
    ReviewDate DATE NOT NULL,
    MID INT NOT NULL,
    BID INT NOT NULL,

    CONSTRAINT FK_Reviews_Member
        FOREIGN KEY (MID)
        REFERENCES Member(MID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT FK_Reviews_Book
        FOREIGN KEY (BID)
        REFERENCES Book(BID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT CHK_Review_Rating
        CHECK (Rating BETWEEN 1 AND 5),

    CONSTRAINT UQ_Review UNIQUE (MID, BID)
);
CREATE TABLE Loan (
    LID INT IDENTITY(1,1) PRIMARY KEY,
    LoanDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    ReturnDate DATE NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Issued',
    BID INT NOT NULL,
    MID INT NOT NULL,

    CONSTRAINT FK_Loan_Book
        FOREIGN KEY (BID)
        REFERENCES Book(BID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT FK_Loan_Member
        FOREIGN KEY (MID)
        REFERENCES Member(MID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT CHK_Loan_Status
        CHECK (Status IN ('Issued', 'Returned', 'Overdue')),

    CONSTRAINT CHK_ReturnDate
        CHECK (ReturnDate IS NULL OR ReturnDate >= LoanDate)
);
CREATE TABLE Payment (
    PID INT IDENTITY(1,1) PRIMARY KEY,
    PaymentDate DATE NOT NULL,
    Amount DECIMAL(10,2) NOT NULL CHECK (Amount > 0),
    PaymentMethod VARCHAR (50)NOT NULL,
    LID INT NOT NULL,

    CONSTRAINT FK_Payment_Loan
        FOREIGN KEY (LID)
        REFERENCES Loan(LID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
---------------------------------------------------------------------------------------------

INSERT INTO Library (LName, Location, ContactNumber, EstablishedYear)
VALUES
('Central Library', 'Downtown City', '71117581', 1998),
('Science Library', 'University Campus', '77494911', 2005);
select * from Library 

INSERT INTO Member (FullName, Email, PhoneNumber, MembershipStartDate)
VALUES
('Noor Abdullah', 'noor@gmail.com', 71117832, '2023-01-15'),
('Sara Ali', 'sara@gmail.com', 77434311, '2023-03-10'),
('Mohamed Salah', 'mohamed@gmail.com', 92934219, '2024-02-01');
select * from Member 

INSERT INTO Staff (FullName, Position, ContactNumber, LID)
VALUES
('Ali Mahmoud', 'Librarian', '01122334455', 1),
('Mona Ibrahim', 'Assistant Librarian', '01199887766', 1),
('Youssef Adel', 'Manager', '01055667788', 2);
select * from Staff 

INSERT INTO Book (ISBN, Title, Genre, Price, AvailabilityStatus, ShelfLocation, LID)
VALUES
('978-1111111111', 'Database Systems', 'Reference', 150.00, 1, 'A1', 1),
('978-2222222222', 'Learn SQL', 'Non-fiction', 120.50, 1, 'B2', 1),
('978-3333333333', 'Harry Potter', 'Fiction', 200.00, 1, 'C3', 2),
('978-4444444444', 'Kids Stories', 'Children', 80.00, 1, 'D4', 2);
select * from Book 

INSERT INTO Reviews (Rating, Comments, ReviewDate, MID, BID)
VALUES
(5, 'Excellent book', '2024-04-01', 1, 1),
(4, 'Very useful', '2024-04-03', 2, 2),
(5, 'Amazing story', '2024-04-05', 3, 3);
select * from Reviews

INSERT INTO Loan (LoanDate, DueDate, ReturnDate, Status, BID, MID)
VALUES
('2024-04-01', '2024-04-15', '2024-04-10', 'Returned', 1, 1),
('2024-04-05', '2024-04-20', NULL, 'Issued', 2, 2),
('2024-04-07', '2024-04-21', NULL, 'Issued', 3, 3);
select * from Loan

INSERT INTO Payment (PaymentDate, Amount, PaymentMethod, LID)
VALUES
('2024-04-10', 20.00, 'Cash', 1),
('2024-04-12', 15.00, 'Credit Card', 2);
select * from Payment
----------------------------------------------------------------------------------------------------------
--1
SELECT * FROM Book;
--2
SELECT Title, Genre, AvailabilityStatus
FROM Book;
--3
SELECT FullName, Email, MembershipStartDate
FROM Member;
--4
SELECT Title, Price AS BookPrice
FROM Book;
--5
SELECT *
FROM Book
WHERE Price > 250;
--6
SELECT *
FROM Member
WHERE MembershipStartDate < '2023-01-01';
--7
--8
SELECT *
FROM Book
ORDER BY Price DESC;
--9
SELECT 
    MAX(Price) AS MaxPrice,
    MIN(Price) AS MinPrice,
    AVG(Price) AS AvgPrice
FROM Book;
--10
SELECT COUNT(*) AS TotalBooks
FROM Book;
--11
SELECT *
FROM Member
WHERE Email IS NULL;
--12
SELECT *
FROM Book
WHERE Title LIKE '%Data%';
--13
SET IDENTITY_INSERT Member ON;

INSERT INTO Member (MID, FullName, Email, PhoneNumber, MembershipStartDate)
VALUES (405, 'Your Name', 'your@email.com', '0100000000', GETDATE());

SET IDENTITY_INSERT Member OFF;
--14
INSERT INTO Book
(ISBN, Title, Genre, Price, AvailabilityStatus, ShelfLocation, LID)
VALUES
('978-9999999999', 'Data Structures', 'Reference', 300.00, 1, 'R5', 1);
INSERT INTO Loan (LoanDate, DueDate, BID, MID)
VALUES
(GETDATE(), DATEADD(DAY, 14, GETDATE()), 1011, 405);
SELECT BID, Title
FROM Book;
INSERT INTO Loan (LoanDate, DueDate, BID, MID)
VALUES
(GETDATE(), DATEADD(DAY, 14, GETDATE()), 1, 1);
--15
INSERT INTO Member (FullName, Email, PhoneNumber, MembershipStartDate)
VALUES ('Test Member', NULL, NULL, GETDATE());
--16
UPDATE Loan
SET ReturnDate = GETDATE(),
    Status = 'Returned'
WHERE MID = 405;
--17
UPDATE Book
SET Price = Price * 1.05
WHERE Price < 200;
--18
UPDATE Member
SET Status = 'Active'
WHERE MembershipStartDate >= DATEADD(MONTH, -6, GETDATE());
--19
DELETE FROM Member
WHERE MID NOT IN (
    SELECT DISTINCT MID FROM Loan
);
-------------------------------------------------------------------------------------------------------
--1
SELECT L.LID, L.LName, S.FullName AS Manager
FROM Library L
JOIN Staff S ON L.LID = S.LID
WHERE S.Position = 'Manager';
--2
SELECT L.LName, B.Title
FROM Library L
JOIN Book B ON L.LID = B.LID
WHERE B.AvailabilityStatus = 1;
--3
SELECT M.*, L.LoanDate, L.DueDate, L.ReturnDate, L.Status, B.Title AS BookTitle
FROM Member M
LEFT JOIN Loan L ON M.MID = L.MID
LEFT JOIN Book B ON L.BID = B.BID
--4
SELECT B.*
FROM Book B
JOIN Library L ON B.LID = L.LID
WHERE L.Location IN ('Zamalek', 'Downtown City');
--5
SELECT *
FROM Book
WHERE Title LIKE 'T%';
--6
SELECT DISTINCT M.*
FROM Member M
JOIN Loan L ON M.MID = L.MID
JOIN Book B ON L.BID = B.BID
WHERE B.Price BETWEEN 100 AND 300;
--7
SELECT DISTINCT M.*
FROM Member M
JOIN Loan L ON M.MID = L.MID
JOIN Book B ON L.BID = B.BID
WHERE B.Title = 'The Alchemist' AND L.ReturnDate IS NOT NULL;
--8
SELECT DISTINCT M.*
FROM Member M
JOIN Loan L ON M.MID = L.MID
JOIN Book B ON L.BID = B.BID
JOIN Staff S ON B.LID = S.LID
WHERE S.FullName = 'Sarah Fathy' 
  AND S.Position = 'Librarian';
--9
SELECT M.FullName, B.Title
FROM Member M
JOIN Loan L ON M.MID = L.MID
JOIN Book B ON L.BID = B.BID
ORDER BY B.Title;
--10
SELECT B.Title, L.LName AS LibraryName, S.FullName AS Manager, B.ShelfLocation
FROM Book B
JOIN Library L ON B.LID = L.LID
JOIN Staff S ON L.LID = S.LID AND S.Position = 'Manager'
WHERE L.Location = 'Cairo Branch';
--11
SELECT *
FROM Staff
WHERE Position = 'Manager';
--12
SELECT M.FullName, R.Rating, R.Comments, R.ReviewDate, B.Title AS BookTitle
FROM Member M
LEFT JOIN Reviews R ON M.MID = R.MID
LEFT JOIN Book B ON R.BID = B.BID;