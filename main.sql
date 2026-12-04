CREATE DATABASE IF NOT EXISTS Data_Digger;
USE Data_Digger;
 
DROP TABLE IF EXISTS OrderDetails;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;

-- Customers Table

CREATE TABLE IF NOT EXISTS Customers(
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(30) NOT NULL,
    Email VARCHAR(30) NOT NULL UNIQUE,
    Address VARCHAR(50) NOT NULL);


INSERT INTO Customers (CustomerID, Name, Email, Address)
VALUES
(1, 'Virendra Nakum', 'virendra@gmail.com', '12 Green Street, Mumbai'),
(2, 'Bhavya Sahetya', 'bhavya@gmail.com', '45 Park Road, Delhi'),
(3, 'Dev Thakkar', 'dev@gmail.com', '78 Lake View, Pune'),
(4, 'Indrajit Jadeda', 'indrajit@gmail.com', '23 Hill Colony, Jaipur'),
(5, 'Alice', 'alice@gmail.com', '90 River Side, Ahmedabad'),
(6, 'Anjli Mehta', 'anjli@gmail.com', '11 MG Road, Surat'),
(7, 'Ketal', 'ketal@gmail.com', '56 Station Road, Vadodara'),
(8, 'Visvakarma', 'visvakarma@gmail.com', '34 Garden City, Rajkot'),
(9, 'Gaurav', 'gaurav@gmail.com', '67 Sunset Boulevard, Nashik'),
(10, 'Vatshal Solanki', 'vatsal@gmail.com', '89 Palm Avenue, Indore');

SELECT * FROM Customers;

UPDATE Customers SET Address ='99 New Street, Surat' WHERE CustomerID=5;

SELECT * FROM Customers WHERE Name='Alice';

DELETE FROM customers WHERE CustomerID=10;


-- Orders Table

CREATE TABLE IF NOT EXISTS Orders(
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID));


INSERT INTO Orders(OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
(101, 1, '2026-11-01', 9600),
(102, 2, '2026-11-05', 6200),
(103, 3, '2026-11-07', 3200),
(104, 4, '2026-11-12', 950),
(105, 5, '2026-11-18', 4700),
(106, 6, '2026-11-21', 5400),
(107, 7, '2026-11-23', 2750),
(108, 8, '2026-11-25', 6800);

SELECT * FROM Orders;

SELECT * FROM Orders WHERE CustomerID=1;

UPDATE Orders SET TotalAmount=9800 WHERE OrderID=101;

DELETE FROM Orders WHERE OrderID=109;

SELECT * FROM Orders WHERE OrderDate BETWEEN '2026-11-01' AND '2026-11-30';

SELECT MAX(TotalAmount) AS HighestAmount FROM Orders;
SELECT MIN(TotalAmount) AS LowestAmount FROM Orders;
SELECT AVG(TotalAmount) AS AverageAmount FROM Orders;


-- Products Table

CREATE TABLE IF NOT EXISTS Products(
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(30) NOT NULL UNIQUE,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL);


INSERT INTO Products (ProductName, Price, Stock)
VALUES
('Pen', 550.00, 10),
('Book', 250.00, 20),
('Bag', 1500.00, 30),
('Bottle', 800.00, 50), 
('Laptop', 45000.00, 8),
('Mouse', 650.00, 40),
('Keyboard', 1200.00, 25),
('Headphones', 2200.00, 12);

SELECT * FROM Products;

SELECT * FROM Products ORDER BY Price DESC;

UPDATE Products SET Price=2000.00 WHERE ProductName='Bag';

DELETE FROM Products WHERE Stock=0;

SELECT * FROM Products WHERE Price BETWEEN 500 AND 2000;

SELECT MAX(Price) AS MaximumPrice FROM Products;
SELECT MIN(Price) AS MinimumPrice FROM Products;


-- OrderDetails Table

CREATE TABLE IF NOT EXISTS OrderDetails(
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    SubTotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID));

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, SubTotal)
VALUES
(101, 1, 2, 1100.00),
(102, 2, 1, 250.00),
(103, 3, 1, 1500.00),
(104, 4, 3, 2400.00),
(105, 5, 1, 12000.00),
(106, 6, 2, 400.00),
(107, 7, 1, 45000.00),
(108, 8, 2, 1300.00); 

SELECT * FROM OrderDetails;

SELECT * FROM OrderDetails WHERE OrderID=105;

SELECT OrderID, SUM(SubTotal) AS TotalRevenue FROM OrderDetails GROUP BY OrderID;

SELECT ProductID, SUM(Quantity) AS TotalSold FROM OrderDetails
GROUP BY ProductID ORDER BY TotalSold DESC LIMIT 3;

SELECT ProductID, COUNT(*) AS TimesSold FROM OrderDetails GROUP BY ProductID;

SELECT
    c.CustomerID,
    c.Name,
    o.OrderID,
    o.TotalAmount
FROM Customers AS c
INNER JOIN Orders AS o ON o.CustomerID = c.CustomerID;

SELECT OrderID, SUM(SubTotal) AS TotalRevenue
FROM OrderDetails
GROUP BY OrderID
HAVING SUM(SubTotal) > 1000;
