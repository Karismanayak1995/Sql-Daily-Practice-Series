--Find duplicate Orders
--For each order, you need to compare it with the previous order of the same customer having the same order amount.

-- Problem Statement

-- Two orders are considered duplicates if they satisfy all of the following:

-- Same customer_id
-- Same order_amount
-- Placed within 5 minutes of each other

-- Return the duplicate order IDs.

CREATE TABLE orders_30_07 (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_time TIMESTAMP,
    order_amount NUMERIC(10,2)
);

INSERT INTO orders_30_07 VALUES

-- Customer 101
(1001,101,'2024-01-01 10:00:00',500),
(1002,101,'2024-01-01 10:03:00',500), -- Duplicate
(1003,101,'2024-01-01 10:12:00',500),

-- Customer 102
(1004,102,'2024-01-01 11:00:00',800),
(1005,102,'2024-01-01 11:04:00',800), -- Duplicate
(1006,102,'2024-01-01 11:20:00',800),

-- Customer 103
(1007,103,'2024-01-01 09:00:00',300),
(1008,103,'2024-01-01 09:07:00',300),

-- Customer 104
(1009,104,'2024-01-01 12:00:00',1000),
(1010,104,'2024-01-01 12:04:00',900),

-- Customer 105
(1011,105,'2024-01-01 08:00:00',750),
(1012,105,'2024-01-01 08:02:00',750), -- Duplicate
(1013,105,'2024-01-01 08:04:00',750), -- Duplicate
(1014,105,'2024-01-01 08:20:00',750),

-- Customer 106
(1015,106,'2024-01-01 14:00:00',600),
(1016,106,'2024-01-01 14:06:00',600);

SELECT * FROM orders_30_07;

WITH previous_order AS (
	SELECT order_id,
	   customer_id,
	   order_amount,
	   order_time,
       LAG(order_time) OVER (PARTITION BY  customer_id,order_amount ORDER BY order_time) as prev_order_time
    FROM orders_30_07
	),order_time_diff AS (
		SELECT order_id,
		  customer_id,
	      order_amount,
	      order_time,
		  prev_order_time,
		  order_time - prev_order_time AS time_diff
		FROM previous_order
	)
--select * from order_time_diff ;
SELECT order_id,
   customer_id 
FROM order_time_diff 
WHERE prev_order_time IS NOT NULL 
AND time_diff <= INTERVAL '5 minutes';

