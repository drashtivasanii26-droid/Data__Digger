
CREATE DATABASE IF NOT EXISTS data_digger;
USE data_digger;

-- Drop Tables in Correct Order
DROP TABLE IF EXISTS orderdetails;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;


-- =================================
-- 1. Customers Table
-- =================================

-- 1. Create Customers Table

CREATE TABLE customers (
    customerID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(100),
    Address VARCHAR(150)
);

-- 2. Insert Sample Customers

INSERT INTO customers (customerID, Name, Email, Address)
VALUES
(1, 'drashti', 'drashti@gmail.com', 'Ahmedabad'),
(2, 'meshva', 'meshva@gmail.com', 'Rajkot'),
(3, 'Charvi', 'charvi@gmail.com', 'Surat'),
(4, 'Daya', 'daya@gmail.com', 'Junagadh'),
(5, 'alice', 'alice@gmail.com', 'Vadodara');

-- 3. Retrieve All Customers

SELECT * FROM customers;

-- 4. Update Customer Address

UPDATE customers
SET Address = 'Baroda'
WHERE customerID = 1;

SELECT * FROM customers;

-- 5. Delete Customer

DELETE FROM customers
WHERE customerID = 4;

SELECT * FROM customers;

-- 6. Display Customers Named Alice

SELECT * FROM customers
WHERE Name = 'alice';


-- =================================
-- 2. Orders Table
-- =================================

-- 1. Create Orders Table

DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES customers(CustomerID)
);

-- 2. Insert at least 5 Sample Orders

INSERT INTO orders (OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
(101, 1, '2026-12-01', 2500.00),
(102, 2, '2026-12-02', 3500.00),
(103, 3, '2026-12-03', 1500.00),
(104, 1, '2026-12-04', 4500.00),
(105, 5, '2026-12-05', 2000.00);

SELECT * FROM orders;

-- 3. Retrieve All Orders Made by a Specific Customer

SELECT * FROM orders
WHERE CustomerID = 1;

-- 4. Update an Order's Total Amount

UPDATE orders
SET TotalAmount = 5000.00
WHERE OrderID = 101;

SELECT * FROM orders;

-- 5. Delete an Order Using OrderID

DELETE FROM orders
WHERE OrderID = 105;

SELECT * FROM orders;

-- 6. Retrieve Orders Placed in the Last 30 Days

SELECT * FROM orders
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY;

-- 7. Retrieve Highest, Lowest and Average Order Amount

SELECT
    MAX(TotalAmount) AS Highest_Amount,
    MIN(TotalAmount) AS Lowest_Amount,
    AVG(TotalAmount) AS Average_Amount
FROM orders;


-- =================================
-- 3. Products Table
-- =================================

-- 1. Create Products Table

DROP TABLE IF EXISTS products;

CREATE TABLE products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    Stock INT
);

-- 2. Insert at least 5 Sample Products

INSERT INTO products (ProductID, ProductName, Price, Stock)
VALUES
(201, 'Laptop', 55000.00, 10),
(202, 'Mouse', 750.00, 25),
(203, 'Keyboard', 1200.00, 15),
(204, 'Headphones', 1800.00, 20),
(205, 'Monitor', 2500.00, 0);

SELECT * FROM products;

-- 3. Retrieve All Products Sorted by Price
-- in Descending Order

SELECT * FROM products
ORDER BY Price DESC;

-- 4. Update the Price of a Specific Product

UPDATE products
SET Price = 60000.00
WHERE ProductID = 201;

SELECT * FROM products;

-- 5. Delete a Product if It Is Out of Stock

DELETE FROM products
WHERE Stock = 0;

SELECT * FROM products;

-- 6. Retrieve Products Whose Price Is
-- Between 500 and 2000

SELECT * FROM products
WHERE Price BETWEEN 500 AND 2000;

-- 7. Retrieve Highest and Lowest Price

SELECT *
FROM products
WHERE Price = (SELECT MAX(Price) FROM products);

SELECT *
FROM products
WHERE Price = (SELECT MIN(Price) FROM products);


-- =================================
-- 4. OrderDetails Table
-- =================================

-- 1. Create OrderDetails Table

DROP TABLE IF EXISTS orderdetails;

CREATE TABLE orderdetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES products(ProductID)
);

-- 2. Insert at least 5 Sample Records

INSERT INTO orderdetails
(OrderDetailID, OrderID, ProductID, Quantity, SubTotal)
VALUES
(1, 101, 201, 2, 90000.00),
(2, 101, 202, 3, 45000.00),
(3, 102, 203, 5, 40000.00),
(4, 102, 204, 4, 2000.00),
(5, 103, 201, 2, 24000.00);

-- Display All Order Details

SELECT * FROM orderdetails;

-- 3. Retrieve All Order Details for a Specific Order

SELECT *
FROM orderdetails
WHERE OrderID = 101;

-- 4. Calculate Total Revenue Generated from All Orders Using SUM()

SELECT SUM(SubTotal) AS TotalRevenue
FROM orderdetails;

-- 5. Retrieve Top 3 Most Ordered Products

SELECT
    ProductID,
    SUM(Quantity) AS TotalQuantity
FROM orderdetails
GROUP BY ProductID
ORDER BY TotalQuantity DESC
LIMIT 3;

-- 6. Count How Many Times a Specific Product Has Been Sold Using COUNT()

SELECT
    ProductID,
    COUNT(*) AS TotalTimesSold
FROM orderdetails
WHERE ProductID = 201
GROUP BY ProductID;
