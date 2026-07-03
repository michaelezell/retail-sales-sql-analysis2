-- 02_data_cleaning.sql
-- Purpose: Check data quality before analysis.

-- Count total records
SELECT COUNT(*) AS total_records FROM retail_sales;

-- Check missing values by important fields
SELECT
    SUM(CASE WHEN transactions_id IS NULL THEN 1 ELSE 0 END) AS missing_transaction_id,
    SUM(CASE WHEN sale_date IS NULL THEN 1 ELSE 0 END) AS missing_sale_date,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS missing_customer_id,
    SUM(CASE WHEN category IS NULL THEN 1 ELSE 0 END) AS missing_category,
    SUM(CASE WHEN quantity IS NULL THEN 1 ELSE 0 END) AS missing_quantity,
    SUM(CASE WHEN price_per_unit IS NULL THEN 1 ELSE 0 END) AS missing_price,
    SUM(CASE WHEN cogs IS NULL THEN 1 ELSE 0 END) AS missing_cogs,
    SUM(CASE WHEN total_sale IS NULL THEN 1 ELSE 0 END) AS missing_total_sale
FROM retail_sales;

-- Check duplicate transaction IDs
SELECT transactions_id, COUNT(*) AS duplicate_count
FROM retail_sales
GROUP BY transactions_id
HAVING COUNT(*) > 1;

-- Validate sales math
SELECT
    transactions_id,
    quantity,
    price_per_unit,
    total_sale,
    quantity * price_per_unit AS expected_total_sale
FROM retail_sales
WHERE ABS(total_sale - (quantity * price_per_unit)) > 0.01;

-- Create a cleaned view for analysis
CREATE OR REPLACE VIEW vw_retail_sales_clean AS
SELECT *
FROM retail_sales
WHERE total_sale IS NOT NULL
  AND cogs IS NOT NULL
  AND quantity IS NOT NULL
  AND price_per_unit IS NOT NULL
  AND age IS NOT NULL;
