-- Create Database
CREATE DATABASE ecommerce;
USE ecommerce;

-- Create Orders Table
CREATE TABLE orders (...);

-- Insert Orders Data
INSERT INTO orders VALUES (...);

-- Create Customers Table
CREATE TABLE customers (...);

-- Insert Customers Data
INSERT INTO customers VALUES (...);


-- Analysis Queries

Query 1: SELECT
SELECT * FROM orders;


Query 2: WHERE
SELECT * FROM orders
WHERE Category = 'Electronics';



Query 3: ORDER BY
SELECT * FROM orders
ORDER BY Price DESC;


Query 4: GROUP BY
SELECT Category,
       SUM(Quantity) AS Total_Quantity
FROM orders
GROUP BY Category;


Query 5: Aggregate Functions (SUM and AVG)
SELECT
SUM(Price * Quantity) AS Total_Sales,
AVG(Price) AS Average_Price
FROM orders;


Query 6: INNER JOIN
SELECT c.CustomerName,
       o.Product
FROM customers c
INNER JOIN orders o
ON c.CustomerID = o.CustomerID;


Query 7: LEFT JOIN
SELECT c.CustomerName,
       o.Product
FROM customers c
LEFT JOIN orders o
ON c.CustomerID = o.CustomerID;


Query 8: Subquery
SELECT *
FROM orders
WHERE Price >
(
SELECT AVG(Price)
FROM orders
);


Query 9: Create View
CREATE VIEW sales_summary AS
SELECT Category,
       SUM(Price * Quantity) AS Revenue
FROM orders
GROUP BY Category;

Then:

SELECT * FROM sales_summary;


Query 10: Create Index
CREATE INDEX idx_category
ON orders(Category);