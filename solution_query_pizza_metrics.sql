-- 1. How many pizzas were ordered?
SELECT COUNT(*) AS total_pizzas 
FROM customer_orders_cleaned;

-- 2. How many unique customer orders were made?
SELECT COUNT(DISTINCT order_id) AS unique_orders 
FROM customer_orders_cleaned;

-- 3. How many successful orders were delivered by each runner?
SELECT runner_id, COUNT(order_id) AS successful_orders
FROM runner_orders_cleaned
WHERE cancellation = "No Cancellation"
GROUP BY 1;

-- 4. How many of each type of pizza was delivered?
SELECT SUM(IF(pizza_id = 1, 1, 0)) AS Meat_Lover, SUM(IF(pizza_id = 2, 1, 0)) AS Vegetarian
FROM customer_orders_cleaned AS c
LEFT JOIN runner_orders_cleaned AS r
ON c.order_id = r.order_id
WHERE r.cancellation = "No Cancellation";

-- 5. How many Vegetarian and Meatlovers were ordered by each customer?
SELECT customer_id, SUM(IF(pizza_id = 1, 1, 0)) AS Meat_Lover, SUM(IF(pizza_id = 2, 1, 0)) AS Vegetarian
FROM customer_orders_cleaned
GROUP BY customer_id;

-- 6. What was the maximum number of pizzas delivered in a single order?
SELECT order_id, COUNT(pizza_id) AS total_pizzas
FROM customer_orders_cleaned
GROUP BY 1
ORDER BY 2 DESC
LIMIT 1;

-- 7. For each customer, how many delivered pizzas had at least 1 change and how many had no changes?
SELECT customer_id, SUM(IF(c.extras = "NONE" AND c.exclusions = "NONE", 1, 0)) AS no_changes, 
SUM(IF(c.extras <> "NONE" OR c.exclusions <> "NONE", 1, 0)) AS changes
FROM customer_orders_cleaned AS c
LEFT JOIN runner_orders_cleaned AS r
ON c.order_id = r.order_id
WHERE r.cancellation = "No Cancellation"
GROUP BY 1;

-- 8. How many pizzas were delivered that had both exclusions and extras?
SELECT SUM(IF(c.extras <> "NONE" AND c.exclusions <> "NONE", 1, 0)) AS exclusions_extras
FROM customer_orders_cleaned AS c
LEFT JOIN runner_orders_cleaned AS r
ON c.order_id = r.order_id
WHERE r.cancellation = "No Cancellation";

-- 9. What was the total volume of pizzas ordered for each hour of the day?
SELECT HOUR(order_time) AS order_hour, COUNT(pizza_id) AS total_pizzas
FROM customer_orders_cleaned
GROUP BY 1;

-- 10. What was the volume of orders for each day of the week?
SELECT DAYNAME(order_time) AS `day`, COUNT(pizza_id) AS total_pizzas
FROM customer_orders_cleaned
GROUP BY 1;