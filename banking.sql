create database banking
use banking;

CREATE TABLE Branch (
    branch_id INT PRIMARY KEY,
    address VARCHAR(100),
    phone VARCHAR(20)
);
CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    address VARCHAR(100),
    phone VARCHAR(20),
    date_of_birth DATE
);
CREATE TABLE Employee (
    employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    position VARCHAR(50),
    branch_id INT,
    FOREIGN KEY (branch_id) REFERENCES Branch(branch_id)
);
CREATE TABLE Account (
    account_number INT PRIMARY KEY,
    type VARCHAR(30),
    balance DECIMAL(10,2),
    date_created DATE,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);
CREATE TABLE [Transaction] (
    transaction_id INT PRIMARY KEY,
    date DATE,
    amount DECIMAL(10,2),
    type VARCHAR(30),
    account_number INT,
    FOREIGN KEY (account_number) REFERENCES Account(account_number)
);
CREATE TABLE Loan (
    loan_id INT PRIMARY KEY,
    type VARCHAR(30),
    amount DECIMAL(10,2),
    issue_date DATE,
    customer_id INT,
    employee_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (employee_id) REFERENCES Employee(employee_id)
);
CREATE TABLE Employee_Customer (
    employee_id INT,
    customer_id INT,
    action_type VARCHAR(50),
    PRIMARY KEY (employee_id, customer_id),
    FOREIGN KEY (employee_id) REFERENCES Employee(employee_id),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);
----------------------------------------------------------------------------------------------
INSERT INTO Branch (branch_id, address, phone) VALUES
(1, '123 Main St, Riyadh', '98872342'),
(2, '456 King St, Jeddah', '77498311'),
(3, '789 Queen St, Dammam', '97886543');
select* from Branch

INSERT INTO Customer (customer_id, name, address, phone, date_of_birth) VALUES
(1, 'Ahmed Ali', 'Riyadh', '050-1234567', '1990-05-14'),
(2, 'Sara Hassan', 'Jeddah', '055-2345678', '1985-12-22'),
(3, 'Omar Khalid', 'Dammam', '053-3456789', '1995-07-30');
select* from Customer

INSERT INTO Employee (employee_id, name, position, branch_id) VALUES
(1, 'Mohammed Saleh', 'Manager', 1),
(2, 'Fatimah Al-Saud', 'Teller', 2),
(3, 'Yousef Ahmed', 'Loan Officer', 3);
select* from Employee 

INSERT INTO Account (account_number, type, balance, date_created, customer_id) VALUES
(1001, 'Saving', 5000.00, '2022-01-10', 1),
(1002, 'Checking', 2500.50, '2023-03-15', 2),
(1003, 'Saving', 10000.00, '2021-11-05', 3);
select* from Account

INSERT INTO [Transaction] (transaction_id, date, amount, type, account_number) VALUES
(1, '2023-12-01', 200.00, 'Deposit', 1001),
(2, '2023-12-02', 150.00, 'Withdrawal', 1002),
(3, '2023-12-03', 500.00, 'Deposit', 1003);
select* from [Transaction];

INSERT INTO Loan (loan_id, type, amount, issue_date, customer_id, employee_id) VALUES
(1, 'Personal', 10000.00, '2023-06-01', 1, 3),
(2, 'Car', 25000.00, '2023-08-15', 2, 3);
select* from Loan;

INSERT INTO Employee_Customer (employee_id, customer_id, action_type) VALUES
(1, 1, 'Account Opening'),
(2, 2, 'Account Maintenance'),
(3, 3, 'Loan Approval');
select* from Employee_Customer;
-----------------------------------------------------------------------------
--1
SELECT b.branch_id, b.address AS branch_name, e.name AS manager_name
FROM Branch b
JOIN Employee e ON b.branch_id = e.branch_id
WHERE e.position LIKE '%Manager%';
--2
SELECT b.address AS branch_name, a.account_number, a.type, a.balance
FROM Branch b
JOIN Employee e ON b.branch_id = e.branch_id
JOIN Account a ON a.customer_id IN (
    SELECT customer_id FROM Employee_Customer WHERE employee_id = e.employee_id
)
ORDER BY b.address;
--3
SELECT c.*, l.loan_id, l.type AS loan_type, l.amount, l.issue_date, l.employee_id
FROM Customer c
LEFT JOIN Loan l ON c.customer_id = l.customer_id;
--4
SELECT l.*
FROM Loan l
JOIN Employee e ON l.employee_id = e.employee_id
JOIN Branch b ON e.branch_id = b.branch_id
WHERE b.address IN ('Alexandria', 'Giza');
--5
SELECT *
FROM Account
WHERE type LIKE 'S%';
--6
SELECT c.*
FROM Customer c
JOIN Account a ON c.customer_id = a.customer_id
WHERE a.balance BETWEEN 20000 AND 50000
--7
SELECT DISTINCT c.name
FROM Customer c
JOIN Loan l ON c.customer_id = l.customer_id
JOIN Employee e ON l.employee_id = e.employee_id
JOIN Branch b ON e.branch_id = b.branch_id
WHERE l.amount > 100000 AND b.address = 'Cairo Main Branch';
--8
SELECT c.*
FROM Customer c
JOIN Employee_Customer ec ON c.customer_id = ec.customer_id
JOIN Employee e ON ec.employee_id = e.employee_id
WHERE e.name = 'Amira Khaled';
--9
SELECT c.name AS customer_name, a.account_number, a.type, a.balance
FROM Customer c
JOIN Account a ON c.customer_id = a.customer_id
ORDER BY c.name, a.type;
--10
SELECT l.loan_id, c.name AS customer_name, e.name AS employee_name, b.address AS branch_name
FROM Loan l
JOIN Customer c ON l.customer_id = c.customer_id
JOIN Employee e ON l.employee_id = e.employee_id
JOIN Branch b ON e.branch_id = b.branch_id
WHERE b.address LIKE '%Cairo%';
--11
SELECT e.*
FROM Employee e
WHERE e.position LIKE '%Manager%';
--12
SELECT c.name AS customer_name, t.transaction_id, t.date, t.amount, t.type, t.account_number
FROM Customer c
LEFT JOIN Account a ON c.customer_id = a.customer_id
LEFT JOIN [Transaction] t ON a.account_number = t.account_number
ORDER BY c.name, t.date;