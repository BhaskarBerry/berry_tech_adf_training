CREATE TABLE dbo.TBL_Department
(
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100),
    Location VARCHAR(100)
);

CREATE TABLE dbo.TBL_Employee
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100),
    Gender VARCHAR(10),
    Salary DECIMAL(10,2),
    DepartmentID INT,

    CONSTRAINT FK_Employee_Department
    FOREIGN KEY (DepartmentID)
    REFERENCES dbo.TBL_Department(DepartmentID)
);

CREATE TABLE dbo.TBL_Orders
(
    OrderID INT PRIMARY KEY,
    EmployeeID INT,
    OrderDate DATE,
    OrderAmount DECIMAL(10,2),

    CONSTRAINT FK_Orders_Employee
    FOREIGN KEY (EmployeeID)
    REFERENCES dbo.TBL_Employee(EmployeeID)
);

INSERT INTO dbo.TBL_Department
(DepartmentID, DepartmentName, Location)
VALUES
(1, 'IT', 'Bangalore'),
(2, 'HR', 'Hyderabad'),
(3, 'Finance', 'Mumbai'),
(4, 'Sales', 'Delhi'),
(5, 'Marketing', 'Chennai'),
(6, 'Operations', 'Pune'),
(7, 'Support', 'Kolkata'),
(8, 'Engineering', 'Bangalore'),
(9, 'Research', 'Hyderabad'),
(10, 'Administration', 'Mumbai');

INSERT INTO dbo.TBL_Employee
(EmployeeID, EmployeeName, Gender, Salary, DepartmentID)
VALUES
(101, 'John', 'Male', 60000, 1),
(102, 'Smith', 'Male', 55000, 2),
(103, 'Priya', 'Female', 65000, 3),
(104, 'David', 'Male', 70000, 4),
(105, 'Anita', 'Female', 50000, 5),
(106, 'Robert', 'Male', 75000, 6),
(107, 'Sneha', 'Female', 58000, 7),
(108, 'Michael', 'Male', 80000, 8),
(109, 'Kiran', 'Male', 62000, 9),
(110, 'Divya', 'Female', 68000, 10);

INSERT INTO dbo.TBL_Orders
(OrderID, EmployeeID, OrderDate, OrderAmount)
VALUES
(1001, 101, '2026-01-10', 15000),
(1002, 102, '2026-01-11', 25000),
(1003, 103, '2026-01-12', 18000),
(1004, 104, '2026-01-13', 30000),
(1005, 105, '2026-01-14', 12000),
(1006, 106, '2026-01-15', 45000),
(1007, 107, '2026-01-16', 22000),
(1008, 108, '2026-01-17', 35000),
(1009, 109, '2026-01-18', 27000),
(1010, 110, '2026-01-19', 40000);
---------------------------------------------------------
---------------------------------------------------------
select * from TBL_Employee;
select * from TBL_Department;
---------------------------------------------------------


SELECT
    E.EmployeeID,
    E.EmployeeName,
    E.Gender,
    E.Salary,
    D.DepartmentID,
    D.DepartmentName,
    D.Location
FROM dbo.TBL_Employee E
INNER JOIN dbo.TBL_Department D
    ON E.DepartmentID = D.DepartmentID;


select * from tbl_Emp_Dep;

---------------------------------------------------------
SELECT
    E.EmployeeID,
    E.EmployeeName,
    D.DepartmentName,
    O.OrderID,
    O.OrderDate,
    O.OrderAmount
FROM dbo.TBL_Employee E
INNER JOIN dbo.TBL_Department D
    ON E.DepartmentID = D.DepartmentID
INNER JOIN dbo.TBL_Orders O
    ON E.EmployeeID = O.EmployeeID;
---------------------------------------------------------
SELECT
    E.EmployeeID,
    E.EmployeeName,
    SUM(O.OrderAmount) AS TotalOrderAmount
FROM dbo.TBL_Employee E
INNER JOIN dbo.TBL_Orders O
    ON E.EmployeeID = O.EmployeeID
GROUP BY
    E.EmployeeID,
    E.EmployeeName;
---------------------------------------------------------
CREATE VIEW dbo.VW_Employee_TotalOrders
AS
SELECT
    E.EmployeeID,
    E.EmployeeName,
    SUM(O.OrderAmount) AS TotalOrderAmount
FROM dbo.TBL_Employee E
INNER JOIN dbo.TBL_Orders O
    ON E.EmployeeID = O.EmployeeID
GROUP BY
    E.EmployeeID,
    E.EmployeeName;
---------------------------------------------------------
select * from VW_Employee_TotalOrders;