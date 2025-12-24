create database CompanyA

 
CREATE TABLE Department (
    DNUM        INT PRIMARY KEY,
    DName       VARCHAR(50),
    HiringDate  DATE
);
CREATE TABLE Employee (
    SSN        INT PRIMARY KEY,
    DNUM       INT,
    BirthDate  DATE,
    Gender     CHAR(1),
    Fname      VARCHAR(30),
    LName      VARCHAR(30),
    Supervises INT,
    FOREIGN KEY (DNUM) REFERENCES Department(DNUM),
    FOREIGN KEY (Supervises) REFERENCES Employee(SSN)
);
CREATE TABLE Dependent (
    DName     VARCHAR(30),
    SSN       INT,
    Gender    CHAR(1),
    BirthDate DATE,
    PRIMARY KEY (DName, SSN),
    FOREIGN KEY (SSN) REFERENCES Employee(SSN)
);
CREATE TABLE Projects (
    PNumber  INT PRIMARY KEY,
    Location VARCHAR(50),
    City     VARCHAR(50),
    Pname    VARCHAR(50)
);
CREATE TABLE Dep_Location (
    DNUM     INT,
    Location VARCHAR(50),
    PRIMARY KEY (DNUM, Location),
    FOREIGN KEY (DNUM) REFERENCES Department(DNUM)
);
CREATE TABLE WorkOn (
    SSN         INT,
    PNumber     INT,
    WorkingHours INT,
    PRIMARY KEY (SSN, PNumber),
    FOREIGN KEY (SSN) REFERENCES Employee(SSN),
    FOREIGN KEY (PNumber) REFERENCES Projects(PNumber)
);

INSERT INTO Department(DNUM, DName,HiringDate)
VALUES (101, 'IT Support', '2020-03-15'), (102, 'Accounting', '2019-11-01'), (103, 'Human Resources', '2021-06-20'), (104, 'Marketing', '2022-01-10'), (105, 'Sales', '2018-09-05')

select*from Department

INSERT INTO Employee(SSN , DNUM, BirthDate, Gender, Fname, LName, Supervises )
VALUES 
(1001, 101, '1958-10-04', 'F', 'Ahmed', 'AlSinani', NULL),
(1002, 102, '1958-10-07', 'F', 'Ali', 'AlSinani', NULL),
(1003, 103, '1958-10-09', 'F', 'Salim', 'AlSinani', NULL),
(1004, 104, '1958-10-03', 'F', 'Hood', 'AlSinani', NULL),
(1005, 105, '1958-10-01', 'M', 'AlZahra', 'AlSinani', NULL)
 
 select*from Employee

 INSERT INTO Dependent (DName, SSN, Gender, BirthDate)
VALUES
('Sara', 1001, 'F', '1980-05-12'),
('Khalid', 1001, 'M', '1983-11-23'),
('Laila', 1002, 'F', '1990-07-15'),
('Omar', 1003, 'M', '1988-02-10'),
('Huda', 1005, 'F', '1992-09-01');

select*from Dependent

INSERT INTO Projects (PNumber, Location, City, Pname)
VALUES
(101, 'Head Office', 'Riyadh', 'Website Redesign'),
(102, 'Branch A', 'Jeddah', 'Mobile App Development'),
(103, 'Branch B', 'Dammam', 'CRM Implementation'),
(104, 'Head Office', 'Riyadh', 'Cloud Migration'),
(105, 'Branch C', 'Mecca', 'Network Upgrade');

select*from Projects

INSERT INTO Dep_Location (DNUM, Location)
VALUES
(101, 'Head Office'),
(102, 'Branch A'),
(103, 'Branch B'),
(104, 'Branch C'),
(105, 'Remote Office');

select*from Dep_Location 

INSERT INTO WorkOn (SSN, PNumber, WorkingHours)
VALUES
(1001, 101, 40),
(1002, 102, 35),
(1003, 103, 30),
(1004, 104, 25),
(1005, 105, 20);

select*from WorkOn 