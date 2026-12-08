create database CompanyDB;
Go

use CompanyDB;
Go

create table Departments(
DepartmentID int primary key Identity(1,1),
DepartmentName varchar(100) not null unique,
Manager varchar(100)
);
go

create table Employees(
EmployeeID int primary key Identity(1,1),
EmployeeName varchar(100) not null,
Salary Decimal(10,2),
DepartmentID int not null,
foreign key (DepartmentID)
references Departments(DepartmentID)
);
GO

create table Skills(
SkillID int primary key Identity(1,1),
SkillName varchar (100) not null unique
);

CREATE TABLE EmployeeSkills (
    EmployeeID INT,
    SkillID INT,
    PRIMARY KEY (EmployeeID, SkillID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID),
    FOREIGN KEY (SkillID) REFERENCES Skills(SkillID)
);

INSERT INTO Departments (DepartmentName, Manager)
VALUES
('IT', 'Suresh'),
('HR', 'Ramesh'),
('Finance', 'Rajesh'),
('Sales', 'Mahesh');

INSERT INTO Employees
(EmployeeName, Salary, DepartmentID)
VALUES
('Rahul', 65000, 1),
('Priya', 45000, 2),
('Arjun', 85000, 1),
('Sneha', 55000, 3),
('Neha', 75000, 1),
('Vikram', 40000, 4),
('Amit', 60000, 3),
('Sara', 48000, 2);

INSERT INTO Skills (SkillName)
VALUES
('C#'),
('SQL'),
('Java'),
('Python'),
('Excel'),
('Accounting'),
('Recruitment');

INSERT INTO EmployeeSkills
(EmployeeID, SkillID)
VALUES
(1, 1),
(1, 2),
(2, 5),
(2, 7),
(3, 3),
(3, 2),
(4, 5),
(4, 6),
(5, 4),
(5, 2);

SELECT * FROM Departments;
SELECT * FROM Employees;
SELECT * FROM Skills;
SELECT * FROM EmployeeSkills;

CREATE DATABASE ShoppingDB;
GO

USE ShoppingDB;
GO

-- Table 1: Customers
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    City VARCHAR(50)
);
GO

-- Table 2: Orders
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
GO

-- Insert records into Customers table
INSERT INTO Customers (CustomerID, CustomerName, Email, City)
VALUES 
    (1, 'Kiran', 'kiran@example.com', 'Hyderabad'),
    (2, 'Meera', 'meera@example.com', 'Mumbai'),
    (3, 'David', 'david@example.com', 'Bangalore'),
    (4, 'Farhan', 'farhan@example.com', 'Delhi'),
    (5, 'Kavya', 'kavya@example.com', 'Chennai');
GO

-- Insert records into Orders table
INSERT INTO Orders (OrderID, CustomerID, OrderDate, Amount)
VALUES 
    (101, 1, '2026-12-01', 15000),
    (102, 2, '2026-12-02', 8500),
    (103, 1, '2026-12-03', 22000),
    (104, 3, '2026-12-04', 4500),
    (105, 4, '2026-12-05', 12000),
    (106, 2, '2026-12-06', 7500);
GO


SELECT * FROM Customers;
SELECT * FROM Orders;
GO

UPDATE Customers
SET City = 'Hyderabad'
WHERE CustomerID = 2;
GO

-- Verify the updated record
SELECT * FROM Customers WHERE CustomerID = 2;
GO

use CompanyDB;
Go

INSERT INTO Employees VALUES
(1, 'Rahul', 101, 60000),
(2, 'Priya', 102, 55000),
(3, 'Arjun', 101, 75000),
(4, 'Sneha', 103, 45000),
(5, 'David', NULL, 50000),
(6, 'Kiran', 999, 65000);

INSERT INTO Departments VALUES
(101, 'IT'),
(102, 'HR'),
(103, 'Finance'),
(104, 'Marketing'),
(105, 'Sales');

use CompanyDB;

SELECT e.EmployeeName, d.DepartmentName
FROM Employees e
INNER JOIN Departments d
ON e.DepartmentID = d.DepartmentID;

SELECT e.EmployeeName, d.DepartmentName
FROM Employees e
full OUTER JOIN Departments d
ON e.DepartmentID = d.DepartmentID;

SELECT e.EmployeeName, d.DepartmentName
FROM Employees e
LEFT JOIN Departments d
ON e.DepartmentID = d.DepartmentID;

SELECT e.EmployeeName, d.DepartmentName
FROM Employees e
RIGHT JOIN Departments d
ON e.DepartmentID = d.DepartmentID;

create procedure GetAllEmployees
as
begin
    select * from Employees;
end;
GO

exec GetAllEmployees;

CREATE PROCEDURE GetEmployeesByDepartment
    @DepartmentID INT
AS
BEGIN
    SELECT *
    FROM Employees
    WHERE DepartmentID = @DepartmentID;
END;
GO

------------------------------
EXEC GetEmployeesByDepartment 101;
EXEC GetEmployeesByDepartment 102;
EXEC GetEmployeesByDepartment 103;

CREATE PROCEDURE GetEmployeesBySalary
    @MinSalary DECIMAL(10, 2),
    @MaxSalary DECIMAL(10, 2)
AS
BEGIN
    SELECT EmployeeName, Salary
    FROM Employees
    WHERE Salary BETWEEN @MinSalary AND @MaxSalary;
END;
GO

EXEC GetEmployeesBySalary 45000, 75000;

CREATE PROCEDURE GetHighSalaryEmployees
    @MinSalary DECIMAL(10, 2) = 50000
AS
BEGIN
    SELECT *
    FROM Employees
    WHERE Salary > @MinSalary;
END;
GO

------------------------------------------------
EXEC GetHighSalaryEmployees;        -- Uses default 50000
EXEC GetHighSalaryEmployees 70000;  -- Overrides default with 70000



CREATE DATABASE BankingDB;
GO

USE BankingDB;
GO

CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    AccountHolder VARCHAR(100),
    Balance DECIMAL(12, 2)
);
GO

INSERT INTO Accounts VALUES
(101, 'Rahul', 50000),
(102, 'Priya', 30000),
(103, 'Arjun', 75000);

SELECT * FROM Accounts;
