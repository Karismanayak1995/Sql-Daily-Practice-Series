
--Q.Calculate the running balance for every customer ordered by transaction date.

CREATE TABLE transactions_28_07 (
    txn_id INT PRIMARY KEY,
    customer_id INT,
    txn_date DATE,
    txn_type VARCHAR(10),
    amount DECIMAL(10,2)
);

INSERT INTO transactions_28_07 VALUES
-- Customer 101
(1,101,'2024-01-01','Credit',1000),
(2,101,'2024-01-03','Debit',200),
(3,101,'2024-01-05','Credit',500),
(4,101,'2024-01-08','Debit',300),
(5,101,'2024-01-10','Credit',700),

-- Customer 102
(6,102,'2024-01-02','Credit',2000),
(7,102,'2024-01-04','Debit',500),
(8,102,'2024-01-06','Debit',200),
(9,102,'2024-01-09','Credit',1000),

-- Customer 103
(10,103,'2024-01-01','Credit',1500),
(11,103,'2024-01-04','Debit',400),
(12,103,'2024-01-07','Credit',800),
(13,103,'2024-01-11','Debit',600),

-- Customer 104
(14,104,'2024-01-03','Credit',500),
(15,104,'2024-01-05','Credit',700),
(16,104,'2024-01-06','Debit',300),
(17,104,'2024-01-08','Debit',100),
(18,104,'2024-01-12','Credit',400),

-- Customer 105
(19,105,'2024-01-02','Credit',3000),
(20,105,'2024-01-05','Debit',1000),
(21,105,'2024-01-07','Debit',500),
(22,105,'2024-01-10','Credit',1200);

SELECT * FROM transactions_28_07;

WITH amount_cte AS (
SELECT txn_id ,
    customer_id,
    txn_date,
    txn_type,
    CASE 
	WHEN txn_type ='Credit'THEN  + amount ELSE  - amount END AS amount
--SUM(amount) OVER (PARTITION BY customer_id ORDER BY txn_date) AS running_balance
FROM transactions_28_07
	)
SELECT *,
SUM(amount) OVER (PARTITION BY customer_id ORDER BY txn_date ) AS running_balance
FROM amount_cte
ORDER BY customer_id, txn_date, txn_id;