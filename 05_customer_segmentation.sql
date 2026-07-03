-- 05_customer_segmentation.sql
-- Purpose: Segment customers by value and buying behavior.

WITH customer_value AS (
    SELECT
        customer_id,
        COUNT(*) AS transactions,
        ROUND(SUM(total_sale), 2) AS total_spend,
        ROUND(AVG(total_sale), 2) AS avg_order_value,
        ROUND(SUM(gross_profit), 2) AS total_profit
    FROM vw_retail_sales_clean
    GROUP BY customer_id
), ranked_customers AS (
    SELECT
        *,
        NTILE(4) OVER (ORDER BY total_spend DESC) AS customer_value_quartile
    FROM customer_value
)
SELECT
    customer_id,
    transactions,
    total_spend,
    avg_order_value,
    total_profit,
    CASE
        WHEN customer_value_quartile = 1 THEN 'High Value'
        WHEN customer_value_quartile = 2 THEN 'Mid-High Value'
        WHEN customer_value_quartile = 3 THEN 'Mid-Low Value'
        ELSE 'Low Value'
    END AS customer_segment
FROM ranked_customers
ORDER BY total_spend DESC;

-- Category preference by customer segment
WITH customer_value AS (
    SELECT customer_id, SUM(total_sale) AS total_spend
    FROM vw_retail_sales_clean
    GROUP BY customer_id
), segments AS (
    SELECT
        customer_id,
        CASE
            WHEN NTILE(4) OVER (ORDER BY total_spend DESC) = 1 THEN 'High Value'
            WHEN NTILE(4) OVER (ORDER BY total_spend DESC) = 2 THEN 'Mid-High Value'
            WHEN NTILE(4) OVER (ORDER BY total_spend DESC) = 3 THEN 'Mid-Low Value'
            ELSE 'Low Value'
        END AS customer_segment
    FROM customer_value
)
SELECT
    s.customer_segment,
    r.category,
    COUNT(*) AS transactions,
    ROUND(SUM(r.total_sale), 2) AS revenue
FROM vw_retail_sales_clean r
JOIN segments s ON r.customer_id = s.customer_id
GROUP BY s.customer_segment, r.category
ORDER BY s.customer_segment, revenue DESC;
