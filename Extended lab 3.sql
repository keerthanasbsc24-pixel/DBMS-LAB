CREATE DATABASE TechSolutions;
USE TechSolutions;

CREATE TABLE Employees(
  EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
  FirstName VARCHAR(50),
  LastName VARCHAR(50),
  Salary DECIMAL(10,2),
  BirthDate DATE,
  HireDate DATE
);

INSERT INTO Employees(EmployeeID,FirstName,LastName,Salary,BirthDate,HireDate)VALUES
('Lucas','Max',55000.30,'1985-06-15','2010-01-20'),
('Hopper','Joyce',65000.20,'1990-08-14','2015-10-01'),
('Nancy','Steve',75000.10,'1992-03-14','2017-01-30'),
('Mike','El',80000.50,'1995-07-22','2019-03-10');
SELECT * FROM Employees;

SELECT EmployeeID,FirstName,LastName,ROUND(Salary)AS RoundSalary from Employees;
SELECT EmployeeID,FirstName,LastName,ABS(Salary)AS AbsoluteSalary from Employees;
SELECT COUNT(Salary)AS CountSalary from Employees;
SELECT CEIL(Salary) from Employees;
SELECT MAX(Salary) AS MaxSalary from Employees;
SELECT MIN(Salary) AS MinSalary from Employees;
SELECT AVG(Salary) AS AvgSalary from Employees;
SELECT SUM(Salary) AS SumSalary from Employees;
SELECT UPPER(FirstName) AS UPPER from Employees;
SELECT LOWER(LastName) AS LOWER from Employees;
SELECT CONCAT(FirstName,' ',LastName) from Employees;
SELECT SUBSTRING(FirstName,1,3) from Employees;
SELECT NOW() AS CurrentDate;
SELECT EmployeeID, EXTRACT(YEAR FROM HireDate) AS OrderYear FROM Employees;
SELECT EmployeeID, DATE_ADD(HireDate, INTERVAL 3 MONTH) AS NewOrderDate FROM Employees;
SELECT EmployeeID, DATEDIFF(HireDate, NOW()) AS DaysSinceOrder FROM Employees;