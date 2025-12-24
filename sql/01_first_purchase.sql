-- First completed order for each customer (cohort month)

SELECT
    customer_id,
    DATE_TRUNC('month', MIN(order_date)) AS cohort_month
FROM orders
WHERE order_status = 'completed'
GROUP BY customer_id;
