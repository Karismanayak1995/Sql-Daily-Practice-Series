--1. Customers Who Purchased Every Month

CREATE TABLE orders_25_07 (
    order_id INT,
    customer_id INT,
    order_date DATE
);

INSERT INTO orders_25_07 VALUES
(1,101,'2024-01-10'),
(2,101,'2024-02-12'),
(3,101,'2024-03-15'),
(4,102,'2024-01-08'),
(5,102,'2024-03-20'),
(6,103,'2024-01-11'),
(7,103,'2024-02-09'),
(8,103,'2024-03-05');

SELECT * FROM orders_25_07;

---------USING CTE---------

WITH total_mnths AS (
    SELECT
	COUNT(DISTINCT EXTRACT(MONTH FROM order_date)) AS mnths
    FROM orders_25_07
	)
SELECT customer_id
FROM orders_25_07
GROUP BY customer_id
HAVING COUNT(DISTINCT EXTRACT(MONTH FROM order_date)) = 
 (
	 SELECT mnths
	 FROM total_mnths
 );

-------USING JOINS-------

WITH customer_months AS
(
    SELECT
        customer_id,
        COUNT(DISTINCT DATE_TRUNC('month', order_date)) AS total_months
    FROM orders_25_07
    GROUP BY customer_id
),
all_months AS
(
    SELECT COUNT(DISTINCT DATE_TRUNC('month', order_date)) AS months
    FROM orders_25_07
)
SELECT c.customer_id
FROM customer_months c
JOIN all_months a
ON c.total_months = a.months;