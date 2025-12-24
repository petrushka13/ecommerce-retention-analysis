-- Customer retention by cohort and month

WITH cohort_orders AS (
    SELECT
        o.customer_id,
        DATE_TRUNC('month', MIN(o.order_date)) OVER (PARTITION BY o.customer_id) AS cohort_month,
        DATE_TRUNC('month', o.order_date) AS order_month
    FROM orders o
    WHERE o.order_status = 'completed'
)
SELECT
    cohort_month,
    EXTRACT(YEAR FROM age(order_month, cohort_month)) * 12 +
    EXTRACT(MONTH FROM age(order_month, cohort_month)) AS month_number,
    COUNT(DISTINCT customer_id) AS active_customers
FROM cohort_orders
GROUP BY cohort_month, month_number
ORDER BY cohort_month, month_number;
