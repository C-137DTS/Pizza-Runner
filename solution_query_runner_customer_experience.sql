-- 1. How many runners signed up for each 1 week period?
SELECT YEARWEEK(registration_date) AS registration_date, COUNT(runner_id) AS total_runners
FROM runners
GROUP BY 1
ORDER BY 2 DESC;

-- 2. What was the average time in minutes it took for each runner to arrive at the Pizza Runner HQ to pickup the order?
SELECT c.order_id, TIMESTAMPDIFF(MINUTE, c.order_time, r.pickup_time) AS diff_minutes
FROM customer_orders_cleaned AS c
LEFT JOIN runner_orders_cleaned AS r
ON c.order_id = r.order_id
WHERE r.pickup_time <> 'UNKNOWN'
GROUP BY c.order_id;
