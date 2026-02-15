-- Create a customer_orders backup
CREATE TABLE customer_orders_cleaned AS SELECT * FROM customer_orders;


SELECT * FROM customer_orders_cleaned WHERE extras IS NULL OR extras = "" OR extras = "null";
UPDATE customer_orders_cleaned SET extras = "NONE" WHERE extras IS NULL OR extras = "" OR extras = "null";