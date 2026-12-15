
/*
PROJECT: E-Commerce Sales Analysis
DATABASE: E_Ticaret
TABLE: Orders_Clean_SQL

PHASE 3: ADVANCED SQL ANALYSIS

Purpose:
To perform advanced sales analysis using CTEs
and Window Functions.
*/

USE E_Ticaret;


-- 1. Revenue by Product Category using CTE

WITH Category_Revenue AS
(
    SELECT
        Product_Category,
        SUM(Net_Sales) AS Total_Revenue
    FROM Orders_Clean_SQL
    GROUP BY Product_Category
)
SELECT *
FROM Category_Revenue
ORDER BY Total_Revenue DESC;


-- 2. Top 3 Product Categories by Revenue

WITH Category_Revenue AS
(
    SELECT TOP 3
        Product_Category,
        SUM(Net_Sales) AS Total_Revenue
    FROM Orders_Clean_SQL
    GROUP BY Product_Category
    ORDER BY Total_Revenue DESC
)
SELECT *
FROM Category_Revenue
ORDER BY Total_Revenue DESC;


-- 3. Top 3 Sales Records per Product Category using ROW_NUMBER

WITH Ranked_Sales AS
(
    SELECT
        Product_Category,
        Order_ID,
        Net_Sales,
        ROW_NUMBER() OVER
        (
            PARTITION BY Product_Category
            ORDER BY Net_Sales DESC
        ) AS Row_Num
    FROM Orders_Clean_SQL
)
SELECT *
FROM Ranked_Sales
WHERE Row_Num <= 3
ORDER BY Product_Category, Row_Num;


-- 4. Sales Ranking using RANK

WITH Ranked_Sales AS
(
    SELECT
        Product_Category,
        Order_ID,
        Net_Sales,
        RANK() OVER
        (
            PARTITION BY Product_Category
            ORDER BY Net_Sales DESC
        ) AS Rank_Num
    FROM Orders_Clean_SQL
)
SELECT *
FROM Ranked_Sales
WHERE Rank_Num <= 3
ORDER BY Product_Category, Rank_Num;


-- 5. Sales Ranking using DENSE_RANK

WITH Ranked_Sales AS
(
    SELECT
        Product_Category,
        Order_ID,
        Net_Sales,
        DENSE_RANK() OVER
        (
            PARTITION BY Product_Category
            ORDER BY Net_Sales DESC
        ) AS Dense_Num
    FROM Orders_Clean_SQL
)
SELECT *
FROM Ranked_Sales
WHERE Dense_Num <= 3
ORDER BY Product_Category, Dense_Num;


-- 6. Monthly Revenue and Running Total

WITH Monthly_Sales AS
(
    SELECT
        YEAR(Order_Date) AS Order_Year,
        MONTH(Order_Date) AS Order_Month,
        SUM(Net_Sales) AS Total_Revenue
    FROM Orders_Clean_SQL
    GROUP BY YEAR(Order_Date), MONTH(Order_Date)
)
SELECT
    Order_Year,
    Order_Month,
    Total_Revenue,
    SUM(Total_Revenue) OVER
    (
        ORDER BY Order_Year, Order_Month
    ) AS Running_Total
FROM Monthly_Sales
ORDER BY Order_Year, Order_Month;


-- 7. Monthly Revenue with Previous and Next Month Comparison

WITH Monthly_Sales AS
(
    SELECT
        YEAR(Order_Date) AS Order_Year,
        MONTH(Order_Date) AS Order_Month,
        SUM(Net_Sales) AS Total_Revenue
    FROM Orders_Clean_SQL
    GROUP BY YEAR(Order_Date), MONTH(Order_Date)
)
SELECT
    Order_Year,
    Order_Month,
    Total_Revenue,
    LAG(Total_Revenue) OVER
    (
        ORDER BY Order_Year, Order_Month
    ) AS Previous_Month_Revenue,
    LEAD(Total_Revenue) OVER
    (
        ORDER BY Order_Year, Order_Month
    ) AS Next_Month_Revenue,
    SUM(Total_Revenue) OVER
    (
        ORDER BY Order_Year, Order_Month
    ) AS Running_Total,
    Total_Revenue - LAG(Total_Revenue) OVER
    (
        ORDER BY Order_Year, Order_Month
    ) AS Monthly_Revenue_Change
FROM Monthly_Sales
ORDER BY Order_Year, Order_Month;
