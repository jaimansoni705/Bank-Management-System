CREATE DATABASE BankingSystem

USE BankingSystem;

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DOB DATE,
    Address VARCHAR(255),
    PhoneNumber VARCHAR(15),
    Email VARCHAR(100),
    CreatedAt TIMESTAMP default current_timestamp
    );
		
    CREATE TABLE Account (
    AccountID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    AccountType ENUM('Savings', 'Current', 'Fixed Deposit'),
    Balance DECIMAL(15, 2),
    OpenDate DATE,
    Status ENUM('Active', 'Inactive', 'Closed'),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);
    
    CREATE TABLE Transaction (
    TransactionID INT PRIMARY KEY AUTO_INCREMENT,
    AccountID INT,
    TransactionType ENUM('Deposit', 'Withdrawal', 'Transfer'),
    Amount DECIMAL(15, 2),
    TransactionDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID)
);

CREATE TABLE Loan (
    LoanID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    LoanType ENUM('Home Loan', 'Car Loan', 'Personal Loan','Education Loan'),
    LoanAmount DECIMAL(15, 2),
    InterestRate DECIMAL(5, 2),
    LoanTermYears INT,
    StartDate DATE,
    EndDate DATE,
    Status ENUM('Active', 'Paid', 'Defaulted'),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

CREATE TABLE Branch (
    BranchID INT PRIMARY KEY AUTO_INCREMENT,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(255),
    BranchPhone VARCHAR(15)
);

CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DOB DATE,
    JobTitle VARCHAR(50),
    BranchID INT,
    Salary DECIMAL(10, 2),
    HireDate DATE,
    FOREIGN KEY (BranchID) REFERENCES Branch(BranchID)
);

CREATE TABLE AccountManager (
    ManagerID INT PRIMARY KEY AUTO_INCREMENT,
    EmployeeID INT,
    AccountID INT,
    AssignDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID)
);

CREATE TABLE Payment (
    PaymentID INT PRIMARY KEY AUTO_INCREMENT,
    LoanID INT,
    PaymentAmount DECIMAL(15, 2),
    PaymentDate DATE,
    FOREIGN KEY (LoanID) REFERENCES Loan(LoanID)
);

CREATE TABLE ATM (
    ATMID INT PRIMARY KEY AUTO_INCREMENT,
    BranchID INT,
    Location VARCHAR(255),
    InstallDate DATE,
    Status ENUM('Active', 'Inactive'),
    FOREIGN KEY (BranchID) REFERENCES Branch(BranchID)
);

CREATE TABLE ATMTransaction (
    ATMTransactionID INT PRIMARY KEY AUTO_INCREMENT,
    ATMID INT,
    AccountID INT,
    TransactionType ENUM('Withdrawal', 'Deposit'),
    Amount DECIMAL(15, 2),
    TransactionDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ATMID) REFERENCES ATM(ATMID),
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID)
);

CREATE TABLE AuditLog (
    LogID INT PRIMARY KEY AUTO_INCREMENT,
    AccountID INT,
    ChangeDescription VARCHAR(255),
    ChangedBy VARCHAR(100),
    ChangeDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID)
);

INSERT INTO Customer (FirstName, LastName, DOB, Address, PhoneNumber, Email)
VALUES 
('John', 'Doe', '1980-04-12', '123 Main St, City A', '555-1234', 'john.doe@example.com'),
('Jane', 'Smith', '1990-08-24', '456 Elm St, City B', '555-5678', 'jane.smith@example.com'),
('Michael', 'Johnson', '1975-11-02', '789 Oak St, City C', '555-9101', 'michael.johnson@example.com'),
('Linda', 'Taylor', '1985-09-10', '100 Maple St, City D', '555-6543', 'linda.taylor@example.com'),
('Daniel', 'Miller', '1978-04-23', '200 Cedar Rd, City E', '555-3241', 'daniel.miller@example.com'),
('Emily', 'Brown', '1995-12-05', '300 Pine St, City F', '555-7894', 'emily.brown@example.com'),
('James', 'Wilson', '1982-07-16', '400 Birch Ave, City G', '555-2378', 'james.wilson@example.com');

INSERT INTO Account (CustomerID, AccountType, Balance, OpenDate, Status)
VALUES
(1, 'Savings', 2500.00, '2020-05-12', 'Active'),
(1, 'Current', 5000.00, '2019-04-21', 'Active'),
(2, 'Savings', 3500.00, '2021-03-15', 'Active'),
(3, 'Fixed Deposit', 10000.00, '2022-07-18', 'Active'),
(4, 'Savings', 7500.00, '2020-06-01', 'Active'),
(4, 'Current', 3000.00, '2021-04-15', 'Active'),
(5, 'Savings', 1500.00, '2022-01-22', 'Active'),
(6, 'Fixed Deposit', 20000.00, '2023-03-08', 'Active'),
(7, 'Savings', 5000.00, '2022-08-14', 'Active'),
(2, 'Savings', 4200.00, '2023-09-12', 'Inactive');

INSERT INTO Transaction (AccountID, TransactionType, Amount, TransactionDate)
VALUES
(1, 'Deposit', 1000.00, '2023-10-01'),
(2, 'Withdrawal', 500.00, '2023-09-15'),
(3, 'Deposit', 750.00, '2023-08-10'),
(1, 'Transfer', 200.00, '2023-09-25'),
(4, 'Deposit', 1500.00, '2023-07-01'),
(4, 'Withdrawal', 800.00, '2023-07-15'),
(5, 'Deposit', 2500.00, '2023-06-20'),
(6, 'Deposit', 1200.00, '2023-04-10'),
(7, 'Withdrawal', 500.00, '2023-05-12'),
(1, 'Deposit', 3000.00, '2023-06-01');

INSERT INTO Loan (CustomerID, LoanType, LoanAmount, InterestRate, LoanTermYears, StartDate, EndDate, Status)
VALUES
(1, 'Home Loan', 150000.00, 5.5, 30, '2020-01-15', '2050-01-15', 'Active'),
(2, 'Car Loan', 20000.00, 7.2, 5, '2022-06-10', '2027-06-10', 'Active'),
(3, 'Personal Loan', 5000.00, 12.5, 2, '2021-04-01', '2023-04-01', 'Paid'),
(4, 'Home Loan', 180000.00, 6.5, 25, '2019-03-25', '2044-03-25', 'Active'),
(5, 'Education Loan', 25000.00, 5.0, 8, '2022-09-01', '2030-09-01', 'Active'),
(6, 'Car Loan', 30000.00, 7.0, 5, '2020-06-15', '2025-06-15', 'Active'),
(7, 'Home Loan', 100000.00, 6.2, 20, '2021-01-10', '2041-01-10', 'Active');

INSERT INTO Branch (BranchName, BranchAddress, BranchPhone)
VALUES
('Main Branch', '101 First Ave, City A', '555-1111'),
('City B Branch', '202 Second St, City B', '555-2222'),
('City C Branch', '303 Third Rd, City C', '555-3333'),
('City D Branch', '111 Maple St, City D', '555-4567'),
('City E Branch', '222 Cedar Rd, City E', '555-6789'),
('City F Branch', '333 Pine St, City F', '555-2345');

INSERT INTO Employee (FirstName, LastName, DOB, JobTitle, BranchID, Salary, HireDate)
VALUES
('Alice', 'Williams', '1985-05-15', 'Manager', 1, 80000.00, '2015-06-01'),
('Bob', 'Brown', '1990-12-08', 'Teller', 2, 35000.00, '2018-10-10'),
('Charlie', 'Davis', '1978-03-22', 'Loan Officer', 3, 60000.00, '2012-04-15'),
('David', 'Moore', '1988-11-30', 'Accountant', 4, 40000.00, '2021-08-01'),
('Sarah', 'Martin', '1992-05-22', 'Loan Officer', 5, 50000.00, '2019-03-12'),
('Peter', 'Clark', '1977-01-09', 'Branch Manager', 6, 75000.00, '2015-11-05'),
('Lisa', 'Walker', '1984-06-17', 'Teller', 3, 30000.00, '2018-05-24');

INSERT INTO AccountManager (EmployeeID, AccountID, AssignDate)
VALUES
(1, 1, '2020-05-12'),
(2, 2, '2019-04-21'),
(3, 3, '2021-03-15'),
(1, 4, '2023-06-01'),
(2, 5, '2022-01-22'),
(3, 6, '2023-03-08'),
(4, 7, '2022-08-14');

INSERT INTO Payment (LoanID, PaymentAmount, PaymentDate)
VALUES
(1, 2000.00, '2023-07-15'),
(2, 500.00, '2023-08-01'),
(1, 2000.00, '2023-09-15'),
(3, 2500.00, '2023-03-15'),
(1, 3000.00, '2023-08-05'),
(2, 1000.00, '2023-09-01'),
(3, 1500.00, '2023-10-01'),
(4, 2500.00, '2023-06-15'),
(1, 2000.00, '2023-07-10');

INSERT INTO ATM (BranchID, Location, InstallDate, Status)
VALUES
(1, 'Downtown Mall, City A', '2019-01-05', 'Active'),
(2, 'Central Plaza, City B', '2020-07-14', 'Active'),
(3, 'North Market, City C', '2021-12-11', 'Active'),
(4, 'Mall Center, City D', '2020-08-15', 'Active'),
(5, 'Downtown, City E', '2021-03-01', 'Active'),
(6, 'Airport Road, City F', '2022-05-10', 'Active');

INSERT INTO ATMTransaction (ATMID, AccountID, TransactionType, Amount, TransactionDate)
VALUES
(1, 1, 'Withdrawal', 500.00, '2023-10-10'),
(2, 2, 'Deposit', 1000.00, '2023-09-20'),
(3, 3, 'Withdrawal', 300.00, '2023-08-05'),
(1, 4, 'Withdrawal', 400.00, '2023-07-20'),
(2, 5, 'Deposit', 1000.00, '2023-08-05'),
(3, 6, 'Withdrawal', 800.00, '2023-09-15'),
(2, 4, 'Deposit', 1500.00, '2023-10-10');

INSERT INTO AuditLog (AccountID, ChangeDescription, ChangedBy, ChangeDate)
VALUES
(1, 'Account created with initial balance', 'System', '2020-05-12'),
(2, 'Balance updated after withdrawal', 'System', '2023-09-15'),
(3, 'Account closed', 'John Doe', '2023-10-02'),
(4, 'Increased balance after deposit', 'System', '2023-07-01'),
(5, 'Account closed due to inactivity', 'Admin', '2023-06-15'),
(6, 'Balance updated after withdrawal', 'System', '2023-09-15'),
(7, 'Account created', 'System', '2022-08-14');

SELECT A.AccountID, A.AccountType, A.Balance, A.Status, C.CustomerID, C.FirstName, C.LastName
FROM Customer C
RIGHT JOIN Account A ON C.CustomerID = A.CustomerID
WHERE A.Balance > 5000;

SELECT T.TransactionID, T.TransactionType, T.Amount, T.TransactionDate
FROM Transaction T
JOIN Account A ON T.AccountID = A.AccountID
JOIN Customer C ON A.CustomerID = C.CustomerID
WHERE C.CustomerID = 2;

SELECT E.FirstName, E.LastName, E.JobTitle, E.Salary
FROM Employee E
WHERE E.BranchID = 1;

SELECT C.FirstName, C.LastName, AT.TransactionType, AT.Amount, AT.TransactionDate
FROM ATMTransaction AT
JOIN Account A ON AT.AccountID = A.AccountID
JOIN Customer C ON A.CustomerID = C.CustomerID
WHERE AT.TransactionType = 'Withdrawal' AND AT.Amount > 200;

SELECT C.FirstName, C.LastName, SUM(A.Balance) AS TotalBalance
FROM Customer C
JOIN Account A ON C.CustomerID = A.CustomerID
GROUP BY C.CustomerID;

SELECT C.FirstName, C.LastName, COUNT(A.AccountID) AS NumberOfAccounts
FROM Customer C
JOIN Account A ON C.CustomerID = A.CustomerID
GROUP BY C.CustomerID;

SELECT A.AccountType, COUNT(T.TransactionID) AS NumberOfTransactions, 
       SUM(T.Amount) AS TotalTransactionAmount
FROM Account A
JOIN Transaction T ON A.AccountID = T.AccountID
GROUP BY A.AccountType;

CREATE VIEW CustomerAccountSummary AS
SELECT 
    C.CustomerID,
    CONCAT(C.FirstName, ' ', C.LastName) AS FullName,
    C.Address,
    C.PhoneNumber,
    A.AccountID,
    A.AccountType,
    A.Balance,
    A.Status
FROM 
    Customer C
JOIN 
    Account A ON C.CustomerID = A.CustomerID;

SELECT * FROM CustomerAccountSummary;
