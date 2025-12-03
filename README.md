# Data Digger -- SQL Mini Project

This project is a beginner-friendly SQL database system created for
learning basic SQL concepts such as creating tables, inserting data, and
running simple queries.

The project contains four main tables: **Customers**, **Products**,
**Orders**, and **OrderDetails**. Basic sample data is inserted into
each table to help practice SQL SELECT queries.

## Database Setup

``` sql
CREATE DATABASE DataDigger;
USE DataDigger;
```

## Tables

### Customers Table

``` sql
CREATE TABLE Customers(
  CustomerID INT PRIMARY KEY AUTO_INCREMENT,
  Name VARCHAR(50),
  Email VARCHAR(100)
);
```

### Products Table

``` sql
CREATE TABLE Products(
  ProductID INT PRIMARY KEY AUTO_INCREMENT,
  ProductName VARCHAR(50),
  Price INT
);
```

### Orders Table

``` sql
CREATE TABLE Orders(
  OrderID INT PRIMARY KEY AUTO_INCREMENT,
  CustomerID INT,
  OrderDate DATE
);
```

### OrderDetails Table

``` sql
CREATE TABLE OrderDetails(
  OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
  OrderID INT,
  ProductID INT,
  Quantity INT
);
```

## Sample Data

### Customers

``` sql
INSERT INTO Customers (Name, Email) VALUES
('Alice','alice@mail.com'),
('Bob','bob@mail.com');
```

### Products

``` sql
INSERT INTO Products (ProductName, Price) VALUES
('Laptop', 50000),
('Mouse', 500);
```

### Orders

``` sql
INSERT INTO Orders (CustomerID, OrderDate) VALUES
(1, '2024-01-10'),
(2, '2024-01-12');
```

### Order Details

``` sql
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES
(1, 1, 1),
(2, 2, 2);
```

## Queries Performed

``` sql
SELECT * FROM Customers;
SELECT * FROM Products ORDER BY Price;
SELECT * FROM Orders WHERE CustomerID = 1;
SELECT SUM(Quantity) FROM OrderDetails;
```

## Summary

This project demonstrates:

-   Creating a database\
-   Creating multiple tables\
-   Inserting sample data\
-   Running basic SQL queries

Perfect for beginners.
