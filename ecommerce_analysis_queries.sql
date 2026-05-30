-- ============================================================
-- E-COMMERCE SALES DATA ANALYSIS
-- Author: Ravichandra Y
-- Tool: MS SQL Server (SSMS)
-- Database: EcommerceSalesAnalysis
-- ============================================================

USE EcommerceSalesAnalysis;

-- =============================================
-- QUERY 1: TOTAL REVENUE & ORDERS OVERVIEW
-- =============================================
SELECT 
    COUNT(*) AS Total_Orders,
    SUM(Total_Price) AS Total_Revenue,
    ROUND(AVG(Total_Price), 2) AS Avg_Order_Value,
    SUM(Quantity) AS Total_Items_Sold
FROM sales_data;

-- =============================================
-- QUERY 2: REVENUE BY PRODUCT CATEGORY
-- =============================================
SELECT 
    Category,
    COUNT(*) AS Total_Orders,
    SUM(Total_Price) AS Total_Revenue,
    ROUND(AVG(Total_Price), 2) AS Avg_Order_Value
FROM sales_data
GROUP BY Category
ORDER BY Total_Revenue DESC;

-- =============================================
-- QUERY 3: TOP 5 BEST SELLING PRODUCTS
-- =============================================
SELECT TOP 5
    Product_Name,
    COUNT(*) AS Times_Ordered,
    SUM(Quantity) AS Total_Qty_Sold,
    SUM(Total_Price) AS Total_Revenue
FROM sales_data
GROUP BY Product_Name
ORDER BY Total_Revenue DESC;

-- =============================================
-- QUERY 4: MONTHLY REVENUE TREND
-- =============================================
SELECT 
    FORMAT(Order_Date, 'yyyy-MM') AS Month,
    COUNT(*) AS Total_Orders,
    SUM(Total_Price) AS Monthly_Revenue
FROM sales_data
GROUP BY FORMAT(Order_Date, 'yyyy-MM')
ORDER BY Month;

-- =============================================
-- QUERY 5: REVENUE BY REGION
-- =============================================
SELECT 
    Region,
    COUNT(*) AS Total_Orders,
    SUM(Total_Price) AS Total_Revenue,
    ROUND(AVG(Total_Price), 2) AS Avg_Order_Value
FROM sales_data
GROUP BY Region
ORDER BY Total_Revenue DESC;

-- =============================================
-- QUERY 6: SHIPPING STATUS BREAKDOWN
-- =============================================
SELECT 
    Shipping_Status,
    COUNT(*) AS Total_Orders,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM sales_data), 2) AS Percentage
FROM sales_data
GROUP BY Shipping_Status
ORDER BY Total_Orders DESC;

-- =============================================
-- QUERY 7: REVENUE BY GENDER
-- =============================================
SELECT 
    Gender,
    COUNT(*) AS Total_Orders,
    SUM(Total_Price) AS Total_Revenue
FROM sales_data
WHERE Gender IS NOT NULL
GROUP BY Gender
ORDER BY Total_Revenue DESC;

-- =============================================
-- QUERY 8: AGE GROUP ANALYSIS
-- =============================================
SELECT 
    CASE 
        WHEN Age < 25 THEN 'Under 25'
        WHEN Age BETWEEN 25 AND 35 THEN '25-35'
        WHEN Age BETWEEN 36 AND 50 THEN '36-50'
        ELSE 'Above 50'
    END AS Age_Group,
    COUNT(*) AS Total_Orders,
    SUM(Total_Price) AS Total_Revenue
FROM sales_data
WHERE Age IS NOT NULL
GROUP BY 
    CASE 
        WHEN Age < 25 THEN 'Under 25'
        WHEN Age BETWEEN 25 AND 35 THEN '25-35'
        WHEN Age BETWEEN 36 AND 50 THEN '36-50'
        ELSE 'Above 50'
    END
ORDER BY Total_Revenue DESC;

-- =============================================
-- QUERY 9: DATA QUALITY CHECK (NULL VALUES)
-- =============================================
SELECT 
    SUM(CASE WHEN Customer_ID IS NULL THEN 1 ELSE 0 END) AS Null_CustomerID,
    SUM(CASE WHEN Gender IS NULL THEN 1 ELSE 0 END) AS Null_Gender,
    SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS Null_Age,
    SUM(CASE WHEN Total_Price IS NULL THEN 1 ELSE 0 END) AS Null_TotalPrice,
    SUM(CASE WHEN Order_Date IS NULL THEN 1 ELSE 0 END) AS Null_OrderDate
FROM sales_data;

-- =============================================
-- QUERY 10: HIGH VALUE ORDERS (ABOVE AVERAGE)
-- =============================================
SELECT 
    Customer_ID,
    Product_Name,
    Category,
    Region,
    Total_Price,
    Order_Date
FROM sales_data
WHERE Total_Price > (SELECT AVG(Total_Price) FROM sales_data)
ORDER BY Total_Price DESC;
