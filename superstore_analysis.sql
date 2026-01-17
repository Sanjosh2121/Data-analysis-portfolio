-- Superstore Sales Analysis Project
-- Author: [Your Name]
-- Date: January 2026

-- =============================================
-- 1. DATA EXPLORATION
-- =============================================

-- View the first 10 rows to understand the data structure
SELECT * FROM superstore LIMIT 10;

-- Check for total number of orders
SELECT COUNT(*) FROM superstore;


-- =============================================
-- 2. KEY BUSINESS QUESTIONS
-- =============================================

-- Question 1: Which Region is making the most money?
-- Insight: The West region leads in sales.
SELECT 
    region, 
    SUM(sales) AS total_revenue 
FROM superstore 
GROUP BY region 
ORDER BY total_revenue DESC;

-- Question 2: Which Categories are losing money?
-- Insight: Tables are the primary source of profit loss.
SELECT 
    category, 
    sub_category, 
    SUM(profit) AS total_profit 
FROM superstore 
GROUP BY category, sub_category 
ORDER BY total_profit ASC;

-- Question 3: Who are our Top 5 Customers?
-- Insight: These are the VIPs we should target for loyalty programs.
SELECT 
    customer_name, 
    SUM(sales) AS total_spent 
FROM superstore 
GROUP BY customer_name 
ORDER BY total_spent DESC 
LIMIT 5;


-- =============================================
-- 3. STRATEGIC INSIGHTS (Advanced)
-- =============================================

-- Question 4: Monthly Sales Trend
-- Insight: Identify seasonality or growth trends.
SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS month_year,
    SUM(sales) AS total_revenue
FROM superstore
GROUP BY month_year
ORDER BY month_year ASC;

-- Question 5: Impact of Discounts on Profitability
-- Insight: Discounts above 20% result in net losses.
SELECT 
    discount,
    AVG(profit) AS avg_profit,
    COUNT(*) AS total_orders
FROM superstore
GROUP BY discount
ORDER BY discount ASC;

-- Question 6: Profit Margin by Shipping Mode
-- Insight: Compare efficiency of shipping methods.
SELECT 
    ship_mode,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    (SUM(profit) / SUM(sales)) * 100 AS profit_margin_percentage
FROM superstore
GROUP BY ship_mode
ORDER BY profit_margin_percentage DESC;