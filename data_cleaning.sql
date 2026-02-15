-- Create a customer_orders backup
CREATE TABLE customer_orders_cleaned AS SELECT * FROM customer_orders;


SELECT * FROM customer_orders_cleaned WHERE extras IS NULL OR extras = "" OR extras = "null";
UPDATE customer_orders_cleaned SET extras = "NONE" WHERE extras IS NULL OR extras = "" OR extras = "null";

SELECT * FROM customer_orders_cleaned WHERE exclusions IS NULL OR exclusions = "" OR exclusions = "null";
UPDATE customer_orders_cleaned SET exclusions = "NONE" WHERE exclusions IS NULL OR exclusions = "" OR exclusions = "null";


-- Create a runner_orders backup
CREATE TABLE runner_orders_cleaned AS SELECT * FROM runner_orders;

SELECT * FROM runner_orders_cleaned WHERE pickup_time IS NULL OR pickup_time = "" OR pickup_time ="null";
UPDATE runner_orders_cleaned SET pickup_time = "UNKNOWN" WHERE pickup_time IS NULL OR pickup_time = "" OR pickup_time ="null";

SELECT * FROM runner_orders_cleaned WHERE distance IS NULL OR distance = "" OR distance ="null";
UPDATE runner_orders_cleaned SET distance = "UNKNOWN" WHERE distance IS NULL OR distance = "" OR distance ="null";

SELECT * FROM runner_orders_cleaned WHERE duration IS NULL OR duration = "" OR duration ="null";
UPDATE runner_orders_cleaned SET duration = "UNKNOWN" WHERE duration IS NULL OR duration = "" OR duration ="null";

SELECT * FROM runner_orders_cleaned WHERE cancellation <> "Restaurant Cancellation" AND cancellation <> "Customer Cancellation" OR cancellation IS NULL;
UPDATE runner_orders_cleaned SET cancellation = "No Cancellation" WHERE cancellation <> "Restaurant Cancellation" AND cancellation <> "Customer Cancellation" OR cancellation IS NULL;