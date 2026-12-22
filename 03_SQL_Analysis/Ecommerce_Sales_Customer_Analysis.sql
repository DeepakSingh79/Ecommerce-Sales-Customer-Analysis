-- ====================================
-- E-COMMERCE SALES & CUSTOMER ANALYSIS
-- ====================================


-- =================================
-- 01. DATABASE & TABLE VERIFICATION
-- =================================

-- 01.1 Create Database
CREATE DATABASE IF NOT EXISTS ecommerce_sales_analysis;

-- 01.2 Select Database
USE ecommerce_sales_analysis;

-- 01.3 Verify Total Records
SELECT
    COUNT(*) AS Total_Records
FROM ecommerce_sales;

-- 01.4 Preview Table Data
SELECT *
FROM ecommerce_sales
LIMIT 10;

-- 01.5 Check Table Structure
DESCRIBE ecommerce_sales;


-- ================================
-- 02. OVERALL BUSINESS PERFORMANCE
-- ================================

-- 02.1 Total Sales
SELECT
    ROUND(SUM(Sales), 0) AS Total_Sales
FROM ecommerce_sales;

-- 02.2 Total Profit
SELECT
    ROUND(SUM(Profit), 0) AS Total_Profit
FROM ecommerce_sales;

-- 02.3 Total Orders
SELECT
    COUNT(DISTINCT OrderID) AS Total_Orders
FROM ecommerce_sales;

-- 02.4 Total Customers
SELECT
    COUNT(DISTINCT CustomerID) AS Total_Customers
FROM ecommerce_sales;

-- 02.5 Average Order Value (AOV)
SELECT
    ROUND(SUM(Sales) / COUNT(DISTINCT OrderID), 0) AS Average_Order_Value
FROM ecommerce_sales;

-- 02.6 Profit Margin
SELECT
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin_Percentage
FROM ecommerce_sales;

-- 02.7 Average Sales per Product
SELECT
    ROUND(SUM(Sales) / COUNT(DISTINCT ProductID), 0) AS Average_Sales_Per_Product
FROM ecommerce_sales;


-- ===============================
-- 03. CATEGORY & PRODUCT ANALYSIS
-- ===============================

-- 03.1 Category-wise Sales & Profit
SELECT
    Category,
    ROUND(SUM(Sales), 0) AS Total_Sales,
    ROUND(SUM(Profit), 0) AS Total_Profit
FROM ecommerce_sales
GROUP BY Category
ORDER BY Total_Sales DESC;

-- 03.2 Top 5 Products by Sales
SELECT
    ProductName,
    ROUND(SUM(Sales), 0) AS Total_Sales
FROM ecommerce_sales
GROUP BY ProductName
ORDER BY Total_Sales DESC
LIMIT 5;

-- 03.3 Bottom 5 Products by Sales
SELECT
    ProductName,
    ROUND(SUM(Sales), 0) AS Total_Sales
FROM ecommerce_sales
GROUP BY ProductName
ORDER BY Total_Sales ASC
LIMIT 5;


-- =====================
-- 04. CUSTOMER ANALYSIS
-- =====================

-- 04.1 Customer Segment-wise Sales & Profit
SELECT
    CustomerSegment,
    ROUND(SUM(Sales), 0) AS Total_Sales,
    ROUND(SUM(Profit), 0) AS Total_Profit
FROM ecommerce_sales
GROUP BY CustomerSegment
ORDER BY Total_Sales DESC;

-- 04.2 Top 10 Customers by Sales
SELECT
    CustomerID,
    ROUND(SUM(Sales), 0) AS Total_Sales
FROM ecommerce_sales
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY Total_Sales DESC
LIMIT 10;


-- =====================
-- 05. REGIONAL ANALYSIS
-- =====================

-- 05.1 Region-wise Sales & Profit
SELECT
    Region,
    ROUND(SUM(Sales), 0) AS Total_Sales,
    ROUND(SUM(Profit), 0) AS Total_Profit
FROM ecommerce_sales
GROUP BY Region
ORDER BY Total_Sales DESC;


-- ==========================
-- 06. MONTHLY SALES ANALYSIS
-- ==========================

-- 06.1 Monthly Sales & Profit
SELECT
    DATE_FORMAT(OrderDate, '%Y-%m') AS Sales_Month,
    ROUND(SUM(Sales), 0) AS Total_Sales,
    ROUND(SUM(Profit), 0) AS Total_Profit
FROM ecommerce_sales
GROUP BY DATE_FORMAT(OrderDate, '%Y-%m')
ORDER BY Sales_Month;

-- 06.2 Lowest 5 Months by Sales
SELECT
    DATE_FORMAT(OrderDate, '%Y-%m') AS Sales_Month,
    ROUND(SUM(Sales), 0) AS Total_Sales
FROM ecommerce_sales
GROUP BY DATE_FORMAT(OrderDate, '%Y-%m')
ORDER BY Total_Sales ASC
LIMIT 5;


-- =====================
-- 07. DISCOUNT ANALYSIS
-- =====================

-- 07.1 Discount-wise Sales & Profit
SELECT
    Discount,
    ROUND(SUM(Sales), 0) AS Total_Sales,
    ROUND(SUM(Profit), 0) AS Total_Profit,
    COUNT(DISTINCT OrderID) AS Total_Orders
FROM ecommerce_sales
GROUP BY Discount
ORDER BY Discount;