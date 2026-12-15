
-- SQL FUNDAMENTALS - WEEK 1 DAY 2

CREATE DATABASE IF NOT EXISTS sales_db1;
USE sales_db1;


-- TABLE 1: Customers
CREATE TABLE day2_customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);


-- TABLE 2: Orders
-- customer_id is intentionally not declared as a foreign key.
-- This lets us demonstrate an order with no matching customer.
CREATE TABLE day2_orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(100),
    amount DECIMAL(10,2)
);


-- TABLE 3: Employees (used for SELF JOIN)
CREATE TABLE day2_employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    manager_id INT
);


-- =========================================================
-- PART 2: INSERT SAMPLE DATA
-- =========================================================

-- Insert customers
INSERT INTO day2_customers
    (customer_id, customer_name, city)
VALUES
    (1, 'Manoj', 'Bangalore'),
    (2, 'Rahul', 'Mysore'),
    (3, 'Priya', 'Chennai'),
    (4, 'Sneha', 'Hyderabad'),
    (5, 'Arjun', 'Bangalore');


-- Insert orders
-- Manoj has two orders.
-- Customer ID 6 has no matching customer record.
INSERT INTO day2_orders
    (order_id, customer_id, product, amount)
VALUES
    (101, 1, 'Laptop', 55000.00),
    (102, 1, 'Mouse', 500.00),
    (103, 2, 'Keyboard', 1500.00),
    (104, 3, 'Phone', 25000.00),
    (105, 6, 'Monitor', 12000.00);


-- Insert employees
-- manager_id refers to another employee_id in this same table.
INSERT INTO day2_employees
    (employee_id, employee_name, manager_id)
VALUES
    (1, 'Manoj', NULL),
    (2, 'Rahul', 1),
    (3, 'Priya', 1),
    (4, 'Sneha', 2),
    (5, 'Arjun', 2);


-- =========================================================
-- PART 3: VERIFY TABLES AND DATA
-- =========================================================

SHOW TABLES;

SELECT * FROM day2_customers;
SELECT * FROM day2_orders;
SELECT * FROM day2_employees;


-- =========================================================
-- PART 4: JOIN PRACTICAL QUERIES
-- =========================================================

-- QUERY 1: INNER JOIN


SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    o.order_id,
    o.product,
    o.amount
FROM day2_customers AS c
INNER JOIN day2_orders AS o
    ON c.customer_id = o.customer_id;


-- QUERY 2: LEFT JOIN


SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    o.order_id,
    o.product,
    o.amount
FROM day2_customers AS c
LEFT JOIN day2_orders AS o
    ON c.customer_id = o.customer_id;


-- QUERY 3: RIGHT JOIN


SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.customer_id AS order_customer_id,
    o.product,
    o.amount
FROM day2_customers AS c
RIGHT JOIN day2_orders AS o
    ON c.customer_id = o.customer_id;


-- QUERY 4: FULL OUTER JOIN SIMULATION IN MYSQL

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.customer_id AS order_customer_id,
    o.product,
    o.amount
FROM day2_customers AS c
LEFT JOIN day2_orders AS o
    ON c.customer_id = o.customer_id

UNION ALL

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.customer_id AS order_customer_id,
    o.product,
    o.amount
FROM day2_customers AS c
RIGHT JOIN day2_orders AS o
    ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;


-- QUERY 5: SHOW WHY A JOIN CAN RETURN REPEATED CUSTOMER DETAILS

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.product,
    o.amount
FROM day2_customers AS c
INNER JOIN day2_orders AS o
    ON c.customer_id = o.customer_id
WHERE c.customer_id = 1;


-- QUERY 6: SUMMARIZE TO ONE ROW PER CUSTOMER

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.amount) AS total_order_amount
FROM day2_customers AS c
LEFT JOIN day2_orders AS o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name;


-- QUERY 7: SELF JOIN

SELECT
    e.employee_id,
    e.employee_name,
    m.employee_name AS manager_name
FROM day2_employees AS e
LEFT JOIN day2_employees AS m
    ON e.manager_id = m.employee_id;

