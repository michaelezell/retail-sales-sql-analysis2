-- 03_exploratory_analysis.sql
-- Purpose: Understand the dataset at a high level.

SELECT COUNT(*) AS valid_transactions FROM vw_retail_sales_clean;

SELECT
    MIN(sale_date) AS first_sale_date,
    MAX(sale_date) AS last_sale_date
FROM vw_retail_sales_clean;

SELECT
    ROUND(SUM(total_sale), 2) AS total_revenue,
    ROUND(SUM(gross_profit), 2) AS total_gross_profit,
    ROUND(AVG(total_sale), 2) AS average_order_value,
    ROUND(AVG(profit_margin_pct), 2) AS average_margin_pct,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM vw_retail_sales_clean;

SELECT category, COUNT(*) AS transactions
FROM vw_retail_sales_clean
GROUP BY category
ORDER BY transactions DESC;

SELECT gender, COUNT(*) AS transactions, ROUND(SUM(total_sale),2) AS revenue
FROM vw_retail_sales_clean
GROUP BY gender
ORDER BY revenue DESC;
