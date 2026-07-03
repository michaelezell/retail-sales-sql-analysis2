-- 06_window_functions.sql
-- Purpose: Demonstrate advanced SQL with window functions.

-- Rank categories by monthly revenue
WITH monthly_category AS (
    SELECT
        year_month,
        category,
        ROUND(SUM(total_sale), 2) AS revenue
    FROM vw_retail_sales_clean
    GROUP BY year_month, category
)
SELECT
    year_month,
    category,
    revenue,
    RANK() OVER (PARTITION BY year_month ORDER BY revenue DESC) AS category_rank
FROM monthly_category
ORDER BY year_month, category_rank;

-- Month-over-month revenue growth
WITH monthly_revenue AS (
    SELECT
        year_month,
        SUM(total_sale) AS revenue
    FROM vw_retail_sales_clean
    GROUP BY year_month
)
SELECT
    year_month,
    ROUND(revenue, 2) AS revenue,
    ROUND(LAG(revenue) OVER (ORDER BY year_month), 2) AS previous_month_revenue,
    ROUND(revenue - LAG(revenue) OVER (ORDER BY year_month), 2) AS revenue_change,
    ROUND(((revenue - LAG(revenue) OVER (ORDER BY year_month)) / NULLIF(LAG(revenue) OVER (ORDER BY year_month), 0)) * 100, 2) AS growth_pct
FROM monthly_revenue
ORDER BY year_month;

-- Running revenue total
WITH daily_revenue AS (
    SELECT sale_date, SUM(total_sale) AS revenue
    FROM vw_retail_sales_clean
    GROUP BY sale_date
)
SELECT
    sale_date,
    ROUND(revenue, 2) AS daily_revenue,
    ROUND(SUM(revenue) OVER (ORDER BY sale_date), 2) AS running_total_revenue
FROM daily_revenue
ORDER BY sale_date;
