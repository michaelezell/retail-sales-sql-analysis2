# Power BI Dashboard Build Guide

## Step 1: Import the Data
Open Power BI Desktop and import `data/retail_sales_clean.csv`.

## Step 2: Confirm Data Types
Set sale_date as Date, sale_time as Time, customer_id as Whole Number, total_sale/cogs/gross_profit as Decimal Number.

## Step 3: Create Measures
```DAX
Total Revenue = SUM(retail_sales_clean[total_sale])
Total Gross Profit = SUM(retail_sales_clean[gross_profit])
Average Order Value = AVERAGE(retail_sales_clean[total_sale])
Profit Margin % = DIVIDE([Total Gross Profit], [Total Revenue])
Total Transactions = COUNTROWS(retail_sales_clean)
Unique Customers = DISTINCTCOUNT(retail_sales_clean[customer_id])
```

## Step 4: Create Visuals
- KPI cards: Total Revenue, Gross Profit, Average Order Value, Profit Margin %, Transactions, Unique Customers
- Bar chart: Revenue by Category
- Line chart: Monthly Revenue Trend
- Bar chart: Revenue by Hour
- Bar chart: Revenue by Age Group
- Matrix: Gender by Category
- Table: Top 10 Customers

## Step 5: Add Slicers
- Category
- Gender
- Age Group
- Year Month

## Step 6: Export Screenshots
After building the dashboard, export or screenshot the dashboard and save it as `images/dashboard.png`.
