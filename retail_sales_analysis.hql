-- Retail Sales Analysis using Apache Hive on Cloudera
-- Step 1: Create a database
CREATE DATABASE IF NOT EXISTS retail_analytics;
USE retail_analytics;

-- Step 2: Create a table matching the CSV columns

CREATE EXTERNAL TABLE retail_sales (
    order_id INT,
    order_date STRING,
    city STRING,
    product STRING,
    category STRING,
    quantity INT,
    unit_price DOUBLE
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE
LOCATION '/user/cloudera/project'
TBLPROPERTIES ('skip.header.line.count'='1');


-- Step 3: Check that the data loaded

SHOW TABLES;
SELECT * FROM retail_sales LIMIT 10;

-- Query 1: Total number of orders
SELECT COUNT(order_id) FROM retail_sales;

-- Query 2: First Sales Analysis
SELECT SUM(quantity * unit_price)
FROM retail_sales
WHERE order_id IS NOT NULL;

-- Query 3: Revenue by city
SELECT city, SUM(quantity * unit_price) AS revenue
FROM retail_sales
WHERE order_id IS NOT NULL
GROUP BY city
ORDER BY revenue DESC;

-- Query 4: Best-selling products by units sold
SELECT product,
SUM(quantity) AS total_quantity
FROM retail_sales
WHERE order_id IS NOT NULL
GROUP BY product
ORDER BY total_quantity DESC;

-- Query 5: Revenue by product category
SELECT category,
SUM(quantity * unit_price) AS revenue
FROM retail_sales
WHERE order_id IS NOT NULL
GROUP BY category
ORDER BY revenue DESC;

-- Query 5: Product wise sales
SELECT product,
SUM(quantity) AS total_quantity
FROM retail_sales
WHERE order_id IS NOT NULL
GROUP BY product
ORDER BY total_quantity DESC;

-- Query 6: Average order value (revenue per order record)
SELECT
SUM(quantity * unit_price) / COUNT(DISTINCT order_id)
AS avg_order_value
FROM retail_sales
WHERE order_id IS NOT NULL;
