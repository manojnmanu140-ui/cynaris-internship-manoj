-- Day 3: SQL Aggregate Functions, GROUP BY, HAVING, and Window Functions

CREATE DATABASE IF NOT EXISTS sales_db2;
USE sales_db2;


DROP TABLE IF EXISTS day3_sales;

CREATE TABLE day3_sales (
    transaction_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    region VARCHAR(50) NOT NULL,
    category VARCHAR(50) NOT NULL,
    product VARCHAR(100) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    sales_date DATE NOT NULL,
    payment_method VARCHAR(50),
    discount DECIMAL(10,2) NULL
);

INSERT INTO day3_sales
(transaction_id, customer_name, region, category, product, quantity,
 unit_price, sales_date, payment_method, discount)
VALUES
(1,  'Manoj',  'South', 'Electronics', 'Laptop',   1, 55000.00, '2026-01-05', 'UPI',  1000.00),
(2,  'Rahul',  'South', 'Electronics', 'Mouse',    2,   500.00, '2026-01-07', 'Cash',    0.00),
(3,  'Priya',  'East',  'Furniture',   'Chair',    1,  4500.00, '2026-01-10', 'Card',  200.00),
(4,  'Sneha',  'South', 'Electronics', 'Keyboard', 1,  1500.00, '2026-01-12', 'UPI',    NULL),
(5,  'Arjun',  'West',  'Furniture',   'Table',    2,  7000.00, '2026-01-15', 'Card',  500.00),
(6,  'Kiran',  'South', 'Electronics', 'Phone',    1, 25000.00, '2026-01-18', 'UPI',  1000.00),
(7,  'Divya',  'East',  'Stationery',  'Notebook', 5,   100.00, '2026-01-20', 'Cash',   NULL),
(8,  'Anil',   'North', 'Electronics', 'Laptop',   1, 60000.00, '2026-01-22', 'Card', 2000.00),
(9,  'Pooja',  'West',  'Furniture',   'Chair',    3,  4000.00, '2026-01-25', 'UPI',   300.00),
(10, 'Vijay',  'South', 'Stationery',  'Pen',     10,    20.00, '2026-01-27', 'Cash',   NULL),
(11, 'Meena',  'North', 'Electronics', 'Phone',    2, 22000.00, '2026-02-01', 'Card', 1500.00),
(12, 'Ravi',   'East',  'Furniture',   'Table',    1,  8000.00, '2026-02-05', 'UPI',   400.00),
(13, 'Asha',   'West',  'Electronics', 'Monitor',  2, 12000.00, '2026-02-10', 'Card',  500.00),
(14, 'Nikhil', 'North', 'Stationery',  'Pen',     20,    25.00, '2026-02-14', 'Cash',   NULL),
(15, 'Rohan',  'South', 'Furniture',   'Desk',     1,  9000.00, '2026-02-18', 'UPI',   300.00),
(16, 'Isha',   'East',  'Electronics', 'Tablet',   1, 18000.00, '2026-02-22', 'Card',  700.00);


SELECT * FROM day3_sales;


-- 1. COUNT: Count the total number of sales transactions
SELECT COUNT(*) AS total_transactions
FROM day3_sales;

-- 2. SUM: Calculate total quantity sold
SELECT SUM(quantity) AS total_quantity_sold
FROM day3_sales;

-- 3. SUM: Calculate total sales revenue
-- Revenue = quantity * unit_price (before discount).
SELECT SUM(quantity * unit_price) AS total_sales_revenue
FROM day3_sales;

-- 4. AVG: Calculate the average unit price
SELECT AVG(unit_price) AS average_unit_price
FROM day3_sales;


-- 5. MAX and MIN: Find the highest and lowest unit prices
SELECT
    MAX(unit_price) AS highest_unit_price,
    MIN(unit_price) AS lowest_unit_price
FROM day3_sales;


-- 6. GROUP BY region and category:
-- Count transactions and calculate revenue per region/category.
SELECT
    region,
    category,
    COUNT(*) AS transaction_count,
    SUM(quantity * unit_price) AS total_revenue
FROM day3_sales
GROUP BY region, category
ORDER BY region, category;

-- 7. GROUP BY month and category, then filter with HAVING:
-- Show monthly category totals only when revenue exceeds 10,000.
SELECT
    DATE_FORMAT(sales_date, '%Y-%m') AS sales_month,
    category,
    COUNT(*) AS transaction_count,
    SUM(quantity * unit_price) AS total_revenue
FROM day3_sales
GROUP BY DATE_FORMAT(sales_date, '%Y-%m'), category
HAVING total_revenue > 10000
ORDER BY sales_month, total_revenue DESC;

-- 8. GROUP BY region with HAVING:
SELECT
    region,
    AVG(unit_price) AS average_unit_price,
    COUNT(*) AS transaction_count
FROM day3_sales
GROUP BY region
HAVING AVG(unit_price) > 5000
ORDER BY average_unit_price DESC;


-- STRETCH GOAL: SUM() OVER()
SELECT
    transaction_id,
    customer_name,
    region,
    product,
    quantity * unit_price AS transaction_revenue,
    SUM(quantity * unit_price) OVER () AS overall_sales_revenue
FROM day3_sales
ORDER BY transaction_id;

-- Extra window-function practice: running sales total by date.
SELECT
    transaction_id,
    sales_date,
    customer_name,
    quantity * unit_price AS transaction_revenue,
    SUM(quantity * unit_price) OVER (
        ORDER BY sales_date, transaction_id
    ) AS running_sales_total
FROM day3_sales
ORDER BY sales_date, transaction_id;
