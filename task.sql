
USE source_db;

DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Departments;

CREATE TABLE Departments (
    DeptID INT PRIMARY KEY AUTO_INCREMENT,
    DeptName VARCHAR(50) NOT NULL,
    Location VARCHAR(50)
);

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY AUTO_INCREMENT,
    EmpName VARCHAR(50) NOT NULL,
    DeptID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

INSERT INTO Departments (DeptName, Location) VALUES
('HR',        'Jaipur'),
('IT',        'Bengaluru'),
('Finance',   'Mumbai'),
('Marketing', 'Delhi');

INSERT INTO Employees (EmpName, DeptID, Salary) VALUES
('Aditi', 1, 40000.00),
('Rohan', 2, 55000.00),
('Meera', NULL, 38000.00),
('Sahil', 2, 60000.00),
('Priya', 3, 45000.00),
('Karan', 1, 42000.00);
