CREATE TEMPORARY TABLE customer_order_counts AS
SELECT
    region,
    customer_id,
    COUNT(*) AS order_count
FROM orders
GROUP BY region, customer_id;


CREATE TEMPORARY TABLE max_orders_per_region AS
SELECT
    region,
    MAX(order_count) AS max_order_count
FROM customer_order_counts
GROUP BY region;

SELECT
    c.region,
    c.customer_id,
    c.order_count
FROM customer_order_counts c
JOIN max_orders_per_region m ON c.region = m.region AND c.order_count = m.max_order_count;


DROP TEMPORARY TABLE customer_order_counts;
DROP TEMPORARY TABLE max_orders_per_region;