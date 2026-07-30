--Product Purchased Together (Market Basket)
--Q.Find all product pairs that were purchased together and count how many times each pair occurred.

CREATE TABLE order_items_26_07_2 (
    order_id INT,
    customer_id INT,
    product_name VARCHAR(50)
);

INSERT INTO order_items_26_07_2 VALUES
-- Order 1001
(1001,101,'Laptop'),
(1001,101,'Mouse'),
(1001,101,'Keyboard'),

-- Order 1002
(1002,102,'Laptop'),
(1002,102,'Mouse'),

-- Order 1003
(1003,103,'Laptop'),
(1003,103,'Headphones'),

-- Order 1004
(1004,104,'Mouse'),
(1004,104,'Keyboard'),

-- Order 1005
(1005,105,'Laptop'),
(1005,105,'Mouse'),
(1005,105,'Keyboard'),
(1005,105,'Monitor'),

-- Order 1006
(1006,106,'Keyboard'),
(1006,106,'Monitor'),

-- Order 1007
(1007,107,'Laptop'),
(1007,107,'Mouse'),
(1007,107,'Monitor'),

-- Order 1008
(1008,108,'Laptop'),
(1008,108,'Keyboard'),

-- Order 1009
(1009,109,'Mouse'),
(1009,109,'Keyboard'),
(1009,109,'Monitor'),

-- Order 1010
(1010,110,'Laptop'),
(1010,110,'Mouse'),
(1010,110,'Keyboard');

SELECT * FROM order_items_26_07_2;

SELECT
    o1.product_name AS product1,
    o2.product_name AS product2,
    COUNT(*) AS purchased_together
FROM order_items_26_07_2 o1
JOIN order_items_26_07_2 o2
  ON o1.order_id = o2.order_id
WHERE o1.product_name > o2.product_name
GROUP BY o1.product_name,o2.product_name
ORDER BY purchased_together DESC;