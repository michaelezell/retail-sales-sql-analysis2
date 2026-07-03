-- 04_business_questions.sql
-- Purpose: Answer business questions that a retail leader would care about.

-- 1. Revenue and profit by category
SELECT
    category,
    COUNT(*) AS transactions,
    ROUND(SUM(total_sale), 2) AS revenue,
    ROUND(SUM(gross_profit), 2) AS gross_profit,
    ROUND(AVG(profit_margin_pct), 2) AS avg_margin_pct
FROM vw_retail_sales_clean
GROUP BY category
ORDER BY revenue DESC;

-- 2. Monthly revenue trend
SELECT
    year_month,
    ROUND(SUM(total_sale), 2) AS monthly_revenue,
    ROUND(SUM(gross_profit), 2) AS monthly_profit,
    COUNT(*) AS transactions
FROM vw_retail_sales_clean
GROUP BY year_month
ORDER BY year_month;

-- 3. Peak selling hours
SELECT
    hour,
    COUNT(*) AS transactions,
    ROUND(SUM(total_sale), 2) AS revenue,
    ROUND(AVG(total_sale), 2) AS avg_order_value
FROM vw_retail_sales_clean
GROUP BY hour
ORDER BY revenue DESC;

-- 4. Customer age groups
SELECT
    age_group,
    COUNT(*) AS transactions,
    ROUND(SUM(total_sale), 2) AS revenue,
    ROUND(AVG(total_sale), 2) AS avg_order_value
FROM vw_retail_sales_clean
GROUP BY age_group
ORDER BY revenue DESC;

-- 5. Gender and category performance
SELECT
    gender,
    category,
    COUNT(*) AS transactions,
    ROUND(SUM(total_sale), 2) AS revenue,
    ROUND(SUM(gross_profit), 2) AS gross_profit
FROM vw_retail_sales_clean
GROUP BY gender, category
ORDER BY gender, revenue DESC;
