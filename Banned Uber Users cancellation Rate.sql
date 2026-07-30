--Uber Cancellation Rate (Banned Users)


CREATE TABLE users_30_07 (
    user_id INT PRIMARY KEY,
    user_type VARCHAR(20),
    banned VARCHAR(3)
);

CREATE TABLE trips_30_07 (
    trip_id INT PRIMARY KEY,
    client_id INT,
    driver_id INT,
    status VARCHAR(30),
    request_date DATE
);

INSERT INTO users_30_07 VALUES
(1,'Client','No'),
(2,'Client','Yes'),
(3,'Client','No'),
(4,'Driver','No'),
(5,'Driver','Yes'),
(6,'Driver','No'),
(7,'Driver','No'),
(8,'Client','No');

INSERT INTO trips_30_07 VALUES
(1,1,4,'completed','2024-01-01'),
(2,1,5,'cancelled_by_driver','2024-01-01'),
(3,2,4,'completed','2024-01-01'),
(4,3,6,'cancelled_by_client','2024-01-01'),
(5,3,7,'completed','2024-01-02'),
(6,8,4,'cancelled_by_driver','2024-01-02'),
(7,1,6,'completed','2024-01-02'),
(8,8,7,'completed','2024-01-03'),
(9,3,4,'cancelled_by_client','2024-01-03'),
(10,1,6,'completed','2024-01-03');

SELECT * FROM users_30_07;
SELECT * FROM trips_30_07;

-- Problem Statement

-- Calculate the daily cancellation rate.

-- Rules
-- Exclude trips where either the client or the driver is banned.
-- A trip is cancelled if:
-- cancelled_by_client
-- cancelled_by_driver
-- Formula:
-- Cancellation Rate = Cancelled Trips / Total Valid Trips × 100

WITH total_trip_cte AS (
    SELECT
        t.request_date,
        COUNT(*) AS total_trips
    FROM trips_30_07 t
    JOIN users_30_07 u
        ON t.client_id = u.user_id
    JOIN users_30_07 d
        ON t.driver_id = d.user_id
    WHERE u.banned = 'No'
      AND d.banned = 'No'
    GROUP BY t.request_date
),
cancelled_trip AS (
    SELECT
        t.request_date,
        COUNT(*) AS total_cancelled_trips
    FROM trips_30_07 t
    JOIN users_30_07 u
        ON t.client_id = u.user_id
    JOIN users_30_07 d
        ON t.driver_id = d.user_id
    WHERE u.banned = 'No'
      AND d.banned = 'No'
      AND t.status IN ('cancelled_by_client', 'cancelled_by_driver')
    GROUP BY t.request_date
)
SELECT
    t.request_date,
    t.total_trips,
    COALESCE(c.total_cancelled_trips, 0) AS total_cancelled_trips,
    ROUND(
        COALESCE(c.total_cancelled_trips, 0) * 100.0 / t.total_trips,
        2
    ) AS cancellation_rate
FROM total_trip_cte t
LEFT JOIN cancelled_trip c
    ON t.request_date = c.request_date
ORDER BY t.request_date;