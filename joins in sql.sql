CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

INSERT INTO Customers (customer_id, customer_name, city)
VALUES
(1, 'Rahul', 'Patna'),
(2, 'Priya', 'Delhi'),
(3, 'Amit', 'Mumbai'),
(4, 'Neha', 'Kolkata');

SELECT*FROM Customers;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(50),
    sales NUMERIC(10,2)
);


INSERT INTO Orders (order_id, customer_id, product, sales)
VALUES
(101, 1, 'Laptop', 50000),
(102, 2, 'Mobile', 20000),
(103, 1, 'Chair', 5000),
(104, 5, 'Table', 10000);

SELECT * FROM Orders;

--inner join
SELECT
    c.customer_name,
    c.city,
    o.product,
    o.sales
FROM Customers AS c
INNER JOIN Orders AS o
ON c.customer_id = o.customer_id;

--left join
SELECT
    c.customer_name,
    o.product,
    o.sales
FROM Customers AS c
LEFT JOIN Orders AS o
ON c.customer_id = o.customer_id;

--right join
SELECT
    c.customer_name,
	c.customer_id,
    o.product,
    o.sales
FROM Customers AS c
RIGHT JOIN Orders AS o
ON c.customer_id = o.customer_id;

--fullouter join
SELECT
    c.customer_name,
	c.city,
    o.product,
    o.sales
FROM Customers AS c
FULL OUTER JOIN Orders AS o
ON c.customer_id = o.customer_id;

--Find customers who have not placed any orders.
SELECT *
FROM Customers AS c
LEFT JOIN Orders AS o
ON c.customer_id = o.customer_id
WHERE o.customer_id IS NULL;


SELECT *
FROM Customers AS c
INNER JOIN Orders AS o
ON c.customer_id = o.customer_id;

