
create database employee;

use employee;

SELECT
    store_id,
    store_name,
    product_name,
    quantity,
    price,
    quantity * price AS sale_value
FROM sales
WHERE quantity * price > (
    SELECT AVG(quantity * price)
    FROM sales
)
ORDER BY sale_value DESC;


-- TASK 2: CORRELATED SUBQUERY - TOP PERFORMER PER REGION
-- The provided sales table does not contain salesperson or region.

DROP TABLE IF EXISTS regional_sales;

CREATE TABLE regional_sales (
    sale_id INT PRIMARY KEY,
    salesperson VARCHAR(50) NOT NULL,
    region VARCHAR(50) NOT NULL,
    sales_amount DECIMAL(12,2) NOT NULL
);

INSERT INTO regional_sales (sale_id, salesperson, region, sales_amount)
VALUES
(1, 'Manoj',  'South', 55000),
(2, 'Manoj',  'South', 18000),
(3, 'Rahul',  'South', 42000),
(4, 'Rahul',  'South', 15000),
(5, 'Priya',  'South', 61000),
(6, 'Priya',  'South', 12000),
(7, 'Anjali', 'North', 72000),
(8, 'Anjali', 'North', 14000),
(9, 'Kiran',  'North', 65000),
(10,'Kiran',  'North', 11000),
(11,'Sneha',  'North', 80000),
(12,'Sneha',  'North',  9000),
(13,'Divya',  'East',  48000),
(14,'Divya',  'East',  17000),
(15,'Arjun',  'East',  52000),
(16,'Arjun',  'East',  13000),
(17,'Pooja',  'East',  45000),
(18,'Pooja',  'East',  16000),
(19,'Vijay',  'West',  68000),
(20,'Vijay',  'West',  10000),
(21,'Meena',  'West',  74000),
(22,'Meena',  'West',   8000),
(23,'Nikhil', 'West',  59000),
(24,'Nikhil', 'West',  12000);

-- Check the regional sales sample data.
SELECT * FROM regional_sales
 ORDER BY region, salesperson, sale_id;

-- Correlated query: compare each salesperson's regional total
-- with the highest salesperson total in that same region.
-- >= returns all tied top performers.
SELECT
    rs1.region,
    rs1.salesperson,
    SUM(rs1.sales_amount) AS total_sales
FROM regional_sales AS rs1
GROUP BY rs1.region, rs1.salesperson
HAVING SUM(rs1.sales_amount) >= (
    SELECT SUM(rs2.sales_amount)
    FROM regional_sales AS rs2
    WHERE rs2.region = rs1.region
    GROUP BY rs2.salesperson
    ORDER BY SUM(rs2.sales_amount) DESC
    LIMIT 1
)
ORDER BY rs1.region;


-- TASK 3: REWRITE THE NESTED SUBQUERY AS A CTE
-- Same business question as the nested query in subqueries.sql:
-- Find stores whose total sales are above the average store total.
-- Here, total sales is calculated as quantity * price.

CREATE TABLE sales (
    store_id INT,
    store_name VARCHAR(50),
    product_name VARCHAR(50),
    quantity INT,
    price DECIMAL(10,2)
);

INSERT INTO sales (store_id, store_name, product_name, quantity, price)
VALUES
(1, 'Apple Store 1', 'iPhone 13 Pro', 1, 6500),
(1, 'Apple Store 1', 'MacBook 14 Pro', 2, 7000),
(1, 'Apple Store 1', 'AirPods', 3, 2500),
(2, 'Apple Store 2', 'iPhone 14', 2, 6000),
(2, 'Apple Store 2', 'MacBook Air', 1, 6800),
(3, 'Apple Store 3', 'iPad Air', 3, 5500),
(3, 'Apple Store 3', 'Apple Watch', 2, 3500),
(1, 'Apple Store 1', 'AirPods Pro', 1, 4500),
(2, 'Apple Store 2', 'iPhone 15', 3, 7000),
(3, 'Apple Store 3', 'MacBook Pro', 1, 6900),
(1, 'Apple Store 1', 'iPad Mini', 2, 5000),
(2, 'Apple Store 2', 'Apple Watch SE', 3, 3000),
(3, 'Apple Store 3', 'AirPods Max', 1, 6500),
(1, 'Apple Store 1', 'iPhone 12', 2, 5000),
(2, 'Apple Store 2', 'MacBook Air M2', 1, 7000);

-- Original nested-subquery approach for comparison:
SELECT
    store_totals.store_name,
    store_totals.total_sales
FROM (
    SELECT
        store_name,
        SUM(quantity * price) AS total_sales
    FROM sales
    GROUP BY store_name
) AS store_totals
WHERE store_totals.total_sales > (
    SELECT AVG(avg_source.total_sales)
    FROM (
        SELECT
            store_name,
            SUM(quantity * price) AS total_sales
        FROM sales
        GROUP BY store_name
    ) AS avg_source
)
ORDER BY store_totals.total_sales DESC;

-- CTE rewrite of the same result:
WITH store_totals AS (
    SELECT
        store_name,
        SUM(quantity * price) AS total_sales
    FROM sales
    GROUP BY store_name
),
average_store_sales AS (
    SELECT AVG(total_sales) AS avg_sales
    FROM store_totals
)
SELECT
    st.store_name,
    st.total_sales,
    av.avg_sales
FROM store_totals AS st
CROSS JOIN average_store_sales AS av
WHERE st.total_sales > av.avg_sales
ORDER BY st.total_sales DESC;


-- TASK 4: CHAIN TWO CTES IN A SINGLE QUERY
-- CTE 1 calculates each salesperson's total in each region.
-- CTE 2 calculates the average salesperson total per region.
-- Final query returns salespeople above their regional average.

WITH salesperson_region_totals AS (
    SELECT
        region,
        salesperson,
        SUM(sales_amount) AS total_sales
    FROM regional_sales
    GROUP BY region, salesperson
),
regional_average AS (
    SELECT
        region,
        AVG(total_sales) AS average_sales
    FROM salesperson_region_totals
    GROUP BY region
)
SELECT
    srt.region,
    srt.salesperson,
    srt.total_sales,
    ra.average_sales
FROM salesperson_region_totals AS srt
JOIN regional_average AS ra
    ON srt.region = ra.region
WHERE srt.total_sales > ra.average_sales
ORDER BY srt.region, srt.total_sales DESC;
