
-- Create database
CREATE DATABASE sales_db;

-- Select database
USE sales_db;

-- Create sales table
CREATE TABLE sales (
    transaction_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    product VARCHAR(100),
    category VARCHAR(50),
    quantity INT,
    unit_price DECIMAL(10,2),
    sales_date DATE,
    payment_method VARCHAR(50),
    discount DECIMAL(5,2)
);

ALTER TABLE sales
MODIFY COLUMN discount DECIMAL(10,2);

-- Insert sample records
INSERT INTO sales VALUES
(1, 'Manoj', 'Bangalore', 'Laptop', 'Electronics', 1, 55000, '2026-01-05', 'UPI', 1000),
(2, 'Rahul', 'Mysore', 'Mouse', 'Electronics', 2, 500, '2026-01-07', 'Cash', 0),
(3, 'Priya', 'Bangalore', 'Chair', 'Furniture', 1, 4500, '2026-01-10', 'Card', 200),
(4, 'Sneha', 'Chennai', 'Keyboard', 'Electronics', 1, 1500, '2026-01-12', 'UPI', NULL),
(5, 'Arjun', 'Hyderabad', 'Table', 'Furniture', 2, 7000, '2026-01-15', 'Card', 500),
(6, 'Kiran', 'Bangalore', 'Phone', 'Electronics', 1, 25000, '2026-01-18', 'UPI', 1000),
(7, 'Divya', 'Mysore', 'Notebook', 'Stationery', 5, 100, '2026-01-20', 'Cash', NULL),
(8, 'Anil', 'Chennai', 'Laptop', 'Electronics', 1, 60000, '2026-01-22', 'Card', 2000),
(9, 'Pooja', 'Hyderabad', 'Chair', 'Furniture', 3, 4000, '2026-01-25', 'UPI', 300),
(10, 'Vijay', 'Bangalore', 'Pen', 'Stationery', 10, 20, '2026-01-27', 'Cash', NULL),
(11, 'Meena', 'Chennai', 'Phone', 'Electronics', 2, 22000, '2026-02-01', 'Card', 1500),
(12, 'Ravi', 'Mysore', 'Table', 'Furniture', 1, 8000, '2026-02-05', 'UPI', 400);





-- =====================================================
-- SQL FUNDAMENTALS - WEEK 1 DAY 1
-- Project: Sample Sales Database
-- Database: sales_db
-- Table: sales
-- =====================================================

USE sales_db;


-- QUERY 1: Display all sales records
-- Concept: SELECT *

SELECT *
FROM sales;


-- QUERY 2: Select specific columns
-- Concept: Selecting required columns

SELECT
    customer_name,
    product,
    quantity,
    unit_price
FROM sales;


-- QUERY 3: Filter sales from Bangalore
-- Concept: WHERE

SELECT *
FROM sales
WHERE city = 'Bangalore';


-- QUERY 4: Filter using AND
-- Concept: Both conditions must be true

SELECT *
FROM sales
WHERE city = 'Bangalore'
AND category = 'Electronics';


-- QUERY 5: Filter using OR
-- Concept: Either condition can be true

SELECT *
FROM sales
WHERE city = 'Bangalore'
OR city = 'Chennai';


-- QUERY 6: Filter using NOT
-- Concept: Exclude a specific condition

SELECT *
FROM sales
WHERE NOT city = 'Bangalore';


-- QUERY 7: Search using LIKE
-- Concept: Pattern matching
-- M% means names starting with M

SELECT *
FROM sales
WHERE customer_name LIKE 'M%';


-- QUERY 8: Filter using IN
-- Concept: Match multiple values

SELECT *
FROM sales
WHERE payment_method IN ('UPI', 'Card');


-- QUERY 9: Filter using BETWEEN
-- Concept: Range filtering (inclusive)

SELECT *
FROM sales
WHERE unit_price BETWEEN 1000 AND 10000;


-- QUERY 10: Identify missing values
-- Concept: IS NULL

SELECT *
FROM sales
WHERE discount IS NULL;


-- =====================================================
-- END OF SQL FUNDAMENTALS WEEK 1 DAY 1
-- =====================================================
