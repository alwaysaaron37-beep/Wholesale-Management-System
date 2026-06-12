CREATE DATABASE WholesaleDB;
USE WholesaleDB;

CREATE TABLE Buyers (
    BuyerID INT PRIMARY KEY,
    BuyerName VARCHAR(100),
    ContactNo VARCHAR(15)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    PurchasePrice DECIMAL(10,2),
    SellingPrice DECIMAL(10,2),
    Stock INT
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    BuyerID INT,
    ProductID INT,
    Quantity INT,
    OrderDate DATE,
    FOREIGN KEY (BuyerID) REFERENCES Buyers(BuyerID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY,
    OrderID INT,
    Amount DECIMAL(10,2),
    Status VARCHAR(20),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

INSERT INTO Buyers VALUES
(1,'ABC Traders','9876543210');

INSERT INTO Products VALUES
(101,'Rice Bag',1200,1400,100);

INSERT INTO Orders VALUES
(1001,1,101,10,'2026-06-11');

INSERT INTO Payments VALUES
(1,1001,14000,'Paid');

CREATE VIEW MonthlyProfit AS
SELECT ProductName,
       (SellingPrice - PurchasePrice) AS ProfitPerUnit
FROM Products;

SELECT * FROM MonthlyProfit;