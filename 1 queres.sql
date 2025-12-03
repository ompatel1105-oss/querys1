CREATE DATABASE DataDigger;
USE DataDigger;

CREATE TABLE Customers(
  CustomerID INT PRIMARY KEY AUTO_INCREMENT,
  Name VARCHAR(50),
  Email VARCHAR(100)
);


CREATE TABLE Products(
  ProductID INT PRIMARY KEY AUTO_INCREMENT,
  ProductName VARCHAR(50),
  Price INT
);


CREATE TABLE Orders(
  OrderID INT PRIMARY KEY AUTO_INCREMENT,
  CustomerID INT,
  OrderDate DATE
);


CREATE TABLE OrderDetails(
  OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
  OrderID INT,
  ProductID INT,
  Quantity INT
);


INSERT INTO Customers (Name, Email) VALUES
('Alice','alice@mail.com'),
('Bob','bob@mail.com');

INSERT INTO Products (ProductName, Price) VALUES
('Laptop', 50000),
('Mouse', 500);

INSERT INTO Orders (CustomerID, OrderDate) VALUES
(1, '2024-01-10'),
(2, '2024-01-12');

INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES
(1, 1, 1),
(2, 2, 2);


SELECT * FROM Customers;                
SELECT * FROM Products ORDER BY Price;  
SELECT * FROM Orders WHERE CustomerID=1;
SELECT SUM(Quantity) FROM OrderDetails; 
