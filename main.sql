CREATE DATABASE IF NOT EXISTS Data_Digger;
USE Data_Digger;

-- Customers Table

CREATE TABLE if not EXISTS Customers(
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(30) NOT NULL,
    Email VARCHAR(30) NOT NULL,
    Address VARCHAR(50) NOT NULL);


INSERT INTO Customers (CustomerID, Name, Email, Address)
VALUES(1, 'Virendra Nakum', 'virendra@example.com', '12 Green Street, Mumbai'),
(2, 'Bhavya Sahetya','bhavya@example.com', '45 Park Road, Delhi'),
(3, 'Dev Thakkar', 'dev@example.com', '78 Lake View, Pune'),
(4, 'Indrajit Jadeda', 'indrajit@example.com', '23 Hill Colony, Jaipur'),
(5, 'Alice', 'alice@example.com', '90 River Side, Ahmedabad');

SELECT * FROM Customers;

UPDATE Customers SET Address ='99 New Street, Surat' WHERE CustomerID=5;

SELECT * FROM Customers WHERE Name='Alice';

DELETE FROM customers WHERE CustomerID=102;


-- Orders Table

CREATE TABLE IF NOT EXISTS Orders(
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT ,
    OrderDate DATE NOT NULL,
    TotalAmount INT NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID));


INSERT INTO Orders(OrderID,CustomerID,OrderDate,TotalAmount)
VALUES(101, 1, '2026-11-01', 9600),
(102, 2,'2026-11-03', 1800),
(103, 3,'2026-11-07', 3200),
(104, 4,'2026-11-12', 950),
(105, 5,'2026-11-18', 4700);


SELECT * FROM Orders;

SELECT * FROM Orders WHERE CustomerID=1;

UPDATE Orders SET TotalAmount=9800 WHERE OrderID=101;

DELETE FROM Orders WHERE OrderID=104;

SELECT * FROM Orders WHERE OrderDate BETWEEN '2026-11-01' AND '2026-11-30';

SELECT MAX(TotalAmount) AS HighestAmount FROM Orders;
SELECT MIN(TotalAmount) AS LowestAmount FROM Orders;
SELECT AVG(TotalAmount) AS AverageAmount FROM Orders;


-- Products Table

CREATE TABLE IF NOT EXISTS Products(
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(30) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL);


INSERT INTO Products (ProductName, Price, Stock)
VALUES
('Pen', 550.00, 10),
('Book', 250.00, 20),
('Bag', 1500.00, 30),
('Bottle', 800.00, 50),
('Chair', 12000.00, 15),
('Table', 200.00, 0);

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
    OrderID INT,
    ProductID INT,
    Quantity INT NOT NULL,
    SubTotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID));

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, SubTotal)
VALUES
(101, 1, 1, 55000.00),
(102, 4, 3, 2400.00),
(103, 3, 2, 3000.00),
(105, 2, 1, 25000.00),
(105, 5, 1, 12000.00);


SELECT * FROM OrderDetails;

SELECT * FROM OrderDetails WHERE OrderID=105;

SELECT OrderID, SUM(SubTotal) AS TotalRevenue FROM OrderDetails GROUP BY OrderID;

SELECT ProductID, SUM(Quantity) AS TotalSold FROM OrderDetails
GROUP BY ProductID ORDER BY TotalSold DESC LIMIT 3;

SELECT ProductID, COUNT(*) AS TimesSold FROM OrderDetails GROUP BY ProductID;
 