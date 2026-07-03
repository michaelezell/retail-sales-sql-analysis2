-- 07_final_report_queries.sql
-- Purpose: Final outputs to support the executive summary and dashboard.

-- Executive KPI table
SELECT
    ROUND(SUM(total_sale), 2) AS total_revenue,
    ROUND(SUM(gross_profit), 2) AS total_gross_profit,
    ROUND(AVG(total_sale), 2) AS avg_order_value,
    ROUND(AVG(profit_margin_pct), 2) AS avg_margin_pct,
    COUNT(*) AS transactions,
    COUNT(DISTINCT customer_id) AS customers
FROM vw_retail_sales_clean;

-- Top 10 customers
SELECT
    customer_id,
    COUNT(*) AS transactions,
    ROUND(SUM(total_sale), 2) AS total_spend,
    ROUND(SUM(gross_profit), 2) AS gross_profit
FROM vw_retail_sales_clean
GROUP BY customer_id
ORDER BY total_spend DESC
LIMIT 10;

-- Best promotion windows by hour and category
SELECT
    hour,
    category,
    COUNT(*) AS transactions,
    ROUND(SUM(total_sale), 2) AS revenue,
    ROUND(SUM(gross_profit), 2) AS gross_profit
FROM vw_retail_sales_clean
GROUP BY hour, category
ORDER BY revenue DESC
LIMIT 15;

-- Categories with revenue share and profit share
WITH totals AS (
    SELECT SUM(total_sale) AS all_revenue, SUM(gross_profit) AS all_profit
    FROM vw_retail_sales_clean
), category_totals AS (
    SELECT category, SUM(total_sale) AS revenue, SUM(gross_profit) AS profit
    FROM vw_retail_sales_clean
    GROUP BY category
)
SELECT
    c.category,
    ROUND(c.revenue, 2) AS revenue,
    ROUND(c.profit, 2) AS profit,
    ROUND((c.revenue / t.all_revenue) * 100, 2) AS revenue_share_pct,
    ROUND((c.profit / t.all_profit) * 100, 2) AS profit_share_pct
FROM category_totals c
CROSS JOIN totals t
ORDER BY revenue DESC;
