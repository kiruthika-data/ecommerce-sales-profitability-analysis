SELECT COUNT(*) 
FROM sales;

-- QUERY 1: Total Sales and Total Profit by Product Category

-- Objective:
-- To identify which product category generates the highest sales
-- and which category generates the highest profit.

SELECT
    "Category",
    ROUND(SUM("Sales")::numeric, 2) AS total_sales,
    ROUND(SUM("Profit")::numeric, 2) AS total_profit
FROM sales
GROUP BY "Category"
ORDER BY total_sales DESC;



-- QUERY 2: Monthly Sales Analysis

-- Objective:
-- To calculate total sales for each month and year.
-- This helps identify monthly sales patterns and seasonal trends.

SELECT
    DATE_TRUNC('month', "Order Date") AS sales_month,
    ROUND(SUM("Sales")::numeric, 2) AS total_sales
FROM sales
GROUP BY DATE_TRUNC('month', "Order Date")
ORDER BY sales_month;



-- QUERY 3: Sales and Profit by Region

-- Objective:
-- To calculate total sales and profit for each region.
-- This helps identify the best-performing geographical regions.

SELECT
    "Region",
    ROUND(SUM("Sales")::numeric, 2) AS total_sales,
    ROUND(SUM("Profit")::numeric, 2) AS total_profit
FROM sales
GROUP BY "Region"
ORDER BY total_sales DESC;



-- QUERY 4: Top 10 Best-Selling Products

-- Objective:
-- To identify the top 10 products based on total sales.
-- This helps the business understand which products
-- contribute the most to overall revenue.

SELECT
    "Product Name",
    ROUND(SUM("Sales")::numeric, 2) AS total_sales
FROM sales
GROUP BY "Product Name"
ORDER BY total_sales DESC
LIMIT 10;



-- QUERY 5: Sales and Profit by Customer Segment

-- Objective:
-- To compare total sales and profit across customer segments.
-- This helps identify which type of customer contributes
-- the most to business performance.

SELECT
    "Segment",
    ROUND(SUM("Sales")::numeric, 2) AS total_sales,
    ROUND(SUM("Profit")::numeric, 2) AS total_profit
FROM sales
GROUP BY "Segment"
ORDER BY total_sales DESC;




-- QUERY 6: Sales and Profit by State

-- Objective:
-- To calculate total sales and profit for each state.
-- This helps identify high-performing and low-performing states.

SELECT
    "State",
    ROUND(SUM("Sales")::numeric, 2) AS total_sales,
    ROUND(SUM("Profit")::numeric, 2) AS total_profit
FROM sales
GROUP BY "State"
ORDER BY total_sales DESC;




-- QUERY 7: Profit Margin by Product Category

-- Objective:
-- To calculate the profit margin percentage for each category.
-- This helps identify which category is more profitable.

SELECT
    "Category",
    ROUND(SUM("Sales")::numeric, 2) AS total_sales,
    ROUND(SUM("Profit")::numeric, 2) AS total_profit,
    ROUND(
        (SUM("Profit") / NULLIF(SUM("Sales"), 0) * 100)::numeric,
        2
    ) AS profit_margin_percentage
FROM sales
GROUP BY "Category"
ORDER BY profit_margin_percentage DESC;



-- QUERY 8: Top 5 Most Profitable Products

-- Objective:
-- To identify the top 5 products based on total profit.
-- This helps the business understand which products
-- contribute the most to overall profit.

SELECT
    "Product Name",
    ROUND(SUM("Profit")::numeric, 2) AS total_profit
FROM sales
GROUP BY "Product Name"
ORDER BY total_profit DESC
LIMIT 5;


-- QUERY 9: Monthly Sales Growth

-- Objective:
-- To calculate monthly sales and compare them with the previous month.
-- This helps identify whether sales are increasing or decreasing.

WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', "Order Date") AS sales_month,
        SUM("Sales") AS total_sales
    FROM sales
    GROUP BY DATE_TRUNC('month', "Order Date")
)

SELECT
    sales_month,
    ROUND(total_sales::numeric, 2) AS total_sales,
    ROUND(
        (total_sales - LAG(total_sales) OVER (ORDER BY sales_month))::numeric,
        2
    ) AS sales_difference
FROM monthly_sales
ORDER BY sales_month;


-- QUERY 10: Sales and Profit by Shipping Mode

-- Objective:
-- To compare total sales and profit across different shipping modes.
-- This helps the business understand which shipping method
-- contributes the most to sales and profit.

SELECT
    "Ship Mode",
    COUNT(*) AS total_orders,
    ROUND(SUM("Sales")::numeric, 2) AS total_sales,
    ROUND(SUM("Profit")::numeric, 2) AS total_profit
FROM sales
GROUP BY "Ship Mode"
ORDER BY total_sales DESC;