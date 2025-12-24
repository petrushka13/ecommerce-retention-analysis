-- All completed orders with customer cohort

WITH first_orders AS (
    SELECT
        customer_id,
        DATE_TRUNC('month', MIN(order_date)) AS cohort_month
    FROM orders
    WHERE order_status = 'completed'
    GROUP BY customer_id
)
SELECT
    o.customer_id,
    f.cohort_month,
    DATE_TRUNC('month', o.order_date) AS order_month
FROM orders o
JOIN first_orders f ON o.customer_id = f.customer_id
WHERE o.order_status = 'completed';
