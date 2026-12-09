CREATE TABLE Sales (
    order_id INT PRIMARY KEY,
    product VARCHAR(50),
    category VARCHAR(50),
    sales NUMERIC(10,2)
);

INSERT INTO Sales (order_id, product, category, sales)
VALUES
(101, 'Laptop', 'Electronics', 50000),
(102, 'Mobile', 'Electronics', 20000),
(103, 'Chair', 'Furniture', 5000),
(104, 'Laptop', 'Electronics', 30000),
(105, 'Table', 'Furniture', 10000);

SELECT * FROM Sales;

SELECT product FROM Sales;

SELECT* FROM Sales
WHERE product='Laptop';

SELECT * FROM Sales
WHERE product='Mobile';

SELECT * FROM Sales
WHERE sales >= 10000;

--Find Laptop records with sales greater than 20,000.
SELECT *FROM Sales
WHERE product='Laptop'
AND sales>=20000;

--Electronics products where sales are greater than 25,000.
SELECT * FROM Sales
WHERE category='Electronics'
AND sales>25000;

--Find all products that belong to the Furniture category OR have sales greater than 40,000.
SELECT * FROM Sales
WHERE category='Furniture'
OR sales>=40000;

--Display all products in ascending order of sales.
SELECT *
FROM Sales
ORDER BY sales DESC;

--Display all products in descending order of sales.
SELECT *
FROM Sales
ORDER BY product DESC;

-- Display all products in ascending order of sales.
SELECT *
FROM Sales
ORDER BY product ASC;

--Find the top 3 highest-selling records.
SELECT * FROM Sales
ORDER BY sales DESC
LIMIT 3;

--Write an SQL query to find the top 2 highest-selling products.
SELECT * FROM Sales
ORDER BY sales DESC
LIMIT 2;

--Find products where sales are less than 20,000.
SELECT product FROM Sales
WHERE sales <= 20000;

-- Display all records in descending order of sales.
SELECT *FROM Sales
ORDER BY sales DESC;

--Find the top 3 highest-selling records.
SELECT * FROM Sales
ORDER BY sales DESC
LIMIT 3;

--Display all unique products.
SELECT DISTINCT product
FROM Sales;

--Display all unique categories.
SELECT DISTINCT category
FROM Sales;

SELECT SUM(sales) AS total_sales
FROM Sales;    

SELECT COUNT(*) AS total_orders
FROM Sales;

SELECT AVG(sales) AS avg_orders
FROM Sales;

SELECT MAX(sales) AS highest_orders
FROM Sales;

SELECT MIN(sales) AS lowest_orders
FROM Sales;

--How much total sales did each category generate?
SELECT
    category,
    SUM(sales) AS total_sales
FROM Sales
GROUP BY category;

--Find the total sales for each product using GROUP BY.
SELECT product,
SUM(sales) as total_sales
from sales
GROUP BY product;

--Find products whose total sales are greater than ₹15,000.
SELECT
    product,
    SUM(sales) AS total_sales
FROM Sales
GROUP BY product
HAVING SUM(sales) > 15000;

--Classify sales into three categories:
SELECT product,sales,
  CASE
    WHEN sales>=40000 THEN 'VERY HIGH'
    WHEN sales>=20000 THEN 'HIGH'
    ELSE 'LOW'
  END AS sales_status
FROM Sales;