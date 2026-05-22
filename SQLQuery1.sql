CREATE DATABASE Company;
GO

USE Company;

CREATE TABLE Employees (
    ID INT PRIMARY KEY IDENTITY,
    Name NVARCHAR(50),
    Position NVARCHAR(50),
    Department NVARCHAR(50)
);

CREATE TABLE EmployeeDetails (
    ID INT PRIMARY KEY IDENTITY,
    EmployeeID INT FOREIGN KEY REFERENCES Employees(ID),
    Email NVARCHAR(50),
    PhoneNumber NVARCHAR(15)
);

INSERT INTO Employees VALUES
('Ivan', 'Manager', 'IT'),
('Anna', 'Developer', 'IT');

INSERT INTO EmployeeDetails VALUES
(1, 'ivan@gmail.com', '111111'),
(2, 'anna@gmail.com', '222222');

-- 1 

CREATE PROCEDURE AddEmployee
    @Name NVARCHAR(50),
    @Position NVARCHAR(50),
    @Department NVARCHAR(50),
    @Email NVARCHAR(50),
    @Phone NVARCHAR(15)
AS
BEGIN
    INSERT INTO Employees
    VALUES (@Name, @Position, @Department);

    DECLARE @EmpID INT;

    SELECT @EmpID = MAX(ID)
    FROM Employees;

    INSERT INTO EmployeeDetails
    VALUES (@EmpID, @Email, @Phone);
END;


-- 2 

CREATE PROCEDURE ShowEmployees
AS
BEGIN
    SELECT Employees.ID, Name, Position, Department, Email, PhoneNumber
    FROM Employees, EmployeeDetails
    WHERE Employees.ID = EmployeeDetails.EmployeeID;
END;

-- 3 

CREATE PROCEDURE UpdateEmployee
    @ID INT,
    @Name NVARCHAR(50)
AS
BEGIN
    UPDATE Employees
    SET Name = @Name
    WHERE ID = @ID;
END;

-- 4 

CREATE PROCEDURE DeleteEmployee
    @ID INT
AS
BEGIN
    DELETE FROM EmployeeDetails
    WHERE EmployeeID = @ID;

    DELETE FROM Employees
    WHERE ID = @ID;
END;

-- 5

CREATE PROCEDURE FindEmployee
    @Department NVARCHAR(50) = NULL
AS
BEGIN
    SELECT *
    FROM Employees
    WHERE Department = @Department
    OR @Department IS NULL;
END;

-- 6 

CREATE PROCEDURE GetEmployeeInfo
    @EmpCount INT OUTPUT,
    @DetailsCount INT OUTPUT
AS
BEGIN
    SELECT @EmpCount = COUNT(*)
    FROM Employees;

    SELECT @DetailsCount = COUNT(*)
    FROM EmployeeDetails;
END;