-- Retail Sales Performance Analysis
-- 01_database_setup.sql
-- SQL dialect: PostgreSQL

DROP TABLE IF EXISTS retail_sales;

CREATE TABLE retail_sales (
    transactions_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(20),
    age NUMERIC,
    category VARCHAR(50),
    quantity NUMERIC,
    price_per_unit NUMERIC(10,2),
    cogs NUMERIC(10,2),
    total_sale NUMERIC(10,2),
    gross_profit NUMERIC(10,2),
    profit_margin_pct NUMERIC(10,2),
    year_month VARCHAR(7),
    hour INT,
    age_group VARCHAR(20)
);

-- Import retail_sales_clean.csv into this table using your SQL tool's CSV import feature.
-- In pgAdmin: right click table > Import/Export Data > select data/retail_sales_clean.csv > header = yes.

SELECT * FROM retail_sales LIMIT 10;
