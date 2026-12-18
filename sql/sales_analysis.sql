
-- =====================================================
-- SALES & BUSINESS PERFORMANCE ANALYSIS
-- Database: sales_analytics
-- Table: superstore
-- Tool: MySQL Workbench
-- Project: Sales Analytics Dashboard
-- =====================================================

USE sales_analytics;


-- =====================================================
-- QUERY 1: OVERALL BUSINESS PERFORMANCE
-- =====================================================

SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity,
    COUNT(DISTINCT `Order ID`) AS Total_Orders,
    COUNT(DISTINCT `Customer ID`) AS Total_Customers
FROM superstore;


-- =====================================================
-- QUERY 2: CATEGORY-WISE SALES AND PROFIT
-- =====================================================

SELECT
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;


-- =====================================================
-- QUERY 3: REGION-WISE PERFORMANCE
-- =====================================================

SELECT
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;


-- =====================================================
-- QUERY 4: MONTHLY SALES TRENDS
-- =====================================================

SELECT
    YEAR(`Order Date`) AS Sales_Year,
    MONTH(`Order Date`) AS Sales_Month,
    MONTHNAME(`Order Date`) AS Month_Name,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY
    YEAR(`Order Date`),
    MONTH(`Order Date`),
    MONTHNAME(`Order Date`)
ORDER BY Sales_Year, Sales_Month;


-- =====================================================
-- QUERY 5: TOP 10 BEST-SELLING PRODUCTS
-- =====================================================

SELECT
    `Product Name`,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM superstore
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;


-- =====================================================
-- QUERY 6: LOSS-MAKING PRODUCTS
-- =====================================================

SELECT
    `Product ID`,
    `Product Name`,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM superstore
GROUP BY `Product ID`, `Product Name`
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC
LIMIT 10;


-- =====================================================
-- QUERY 7: TOP 10 CUSTOMERS BY SALES
-- =====================================================

SELECT
    `Customer ID`,
    `Customer Name`,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM superstore
GROUP BY `Customer ID`, `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;


-- =====================================================
-- QUERY 8: SEGMENT-WISE SALES ANALYSIS
-- =====================================================

SELECT
    Segment,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity,
    COUNT(DISTINCT `Customer ID`) AS Total_Customers,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM superstore
GROUP BY Segment
ORDER BY Total_Sales DESC;


-- =====================================================
-- QUERY 9: SHIPPING MODE ANALYSIS
-- =====================================================

SELECT
    `Ship Mode`,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM superstore
GROUP BY `Ship Mode`
ORDER BY Total_Sales DESC;


-- =====================================================
-- QUERY 10: DISCOUNT IMPACT ANALYSIS
-- =====================================================

SELECT
    Discount,
    COUNT(*) AS Total_Records,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    AVG(Profit) AS Average_Profit
FROM superstore
GROUP BY Discount
ORDER BY Discount;


-- =====================================================
-- QUERY 11: SUB-CATEGORY PERFORMANCE
-- =====================================================

SELECT
    `Sub-Category`,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM superstore
GROUP BY `Sub-Category`
ORDER BY Total_Sales DESC;


-- =====================================================
-- QUERY 12: TOP 10 STATES BY SALES
-- =====================================================

SELECT
    `State/Province`,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM superstore
GROUP BY `State/Province`
ORDER BY Total_Sales DESC
LIMIT 10;


-- =====================================================
-- QUERY 13: CATEGORY-WISE PROFIT MARGIN
-- =====================================================

SELECT
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND(
        (SUM(Profit) / SUM(Sales)) * 100, 2
    ) AS Profit_Margin_Percentage
FROM superstore
GROUP BY Category
ORDER BY Profit_Margin_Percentage DESC;


-- =====================================================
-- QUERY 14: OVERALL BUSINESS PROFIT MARGIN
-- =====================================================

SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND(
        (SUM(Profit) / SUM(Sales)) * 100, 2
    ) AS Overall_Profit_Margin
FROM superstore;
