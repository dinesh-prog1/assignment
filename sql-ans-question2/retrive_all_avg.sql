-------------------------Create departments table--------------
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL
);

-------------------------Create employees table--------------------
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100) NOT NULL,
    DepartmentID INT,
    HireDate DATE NOT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

----------------Create salaries table-------------
CREATE TABLE Salaries (
    SalaryID INT PRIMARY KEY,
    EmployeeID INT,
    SalaryAmount DECIMAL(10, 2) NOT NULL,
    EffectiveDate DATE NOT NULL,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

--------------query answer----------------------
SELECT d.DepartmentName, COUNT(e.EmployeeID) AS NumberOfEmployees, AVG(s.SalaryAmount) AS AverageLatestSalary
FROM Departments d
JOIN Employees e 
    ON d.DepartmentID = e.DepartmentID
JOIN (
    SELECT s1.EmployeeID, s1.SalaryAmount
    FROM Salaries s1
    JOIN (
        SELECT EmployeeID, MAX(EffectiveDate) AS LatestDate
        FROM Salaries
        GROUP BY EmployeeID
    ) s2
    ON s1.EmployeeID = s2.EmployeeID 
    AND s1.EffectiveDate = s2.LatestDate
) s
ON e.EmployeeID = s.EmployeeID
GROUP BY d.DepartmentName;