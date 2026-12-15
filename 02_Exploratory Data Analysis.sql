
/*
PROJECT: E-Commerce Sales Analysis
DATABASE: E_Ticaret
TABLE: Orders_Clean_SQL

PHASE 2: EXPLORATORY DATA ANALYSIS (EDA)

Purpose:
To analyze sales performance, customer behavior,
product categories and sales channels.
*/

USE E_Ticaret;


-- 1. Overall Business KPIs

SELECT
    SUM(Net_Sales) AS Total_Revenue,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    COUNT(DISTINCT Customer_ID) AS Total_Customers,
    SUM(Quantity) AS Total_Units_Sold
FROM Orders_Clean_SQL;


-- 2. Average Order Value (AOV)

SELECT
    SUM(Net_Sales) / COUNT(DISTINCT Order_ID) AS Average_Order_Value
FROM Orders_Clean_SQL;


-- 3. Monthly Revenue Analysis

SELECT
    YEAR(Order_Date) AS Order_Year,
    MONTH(Order_Date) AS Order_Month,
    SUM(Net_Sales) AS Total_Revenue
FROM Orders_Clean_SQL
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Order_Year, Order_Month;


-- 4. Revenue by Product Category

SELECT
    Product_Category,
    SUM(Net_Sales) AS Total_Revenue
FROM Orders_Clean_SQL
GROUP BY Product_Category
ORDER BY Total_Revenue DESC;


-- 5. Revenue by Sales Channel

SELECT
    Sales_Channel,
    SUM(Net_Sales) AS Total_Revenue
FROM Orders_Clean_SQL
GROUP BY Sales_Channel
ORDER BY Total_Revenue DESC;


-- 6. Top 5 Products by Quantity Sold

SELECT TOP 5
    Product_ID,
    SUM(Quantity) AS Total_Quantity
FROM Orders_Clean_SQL
GROUP BY Product_ID
ORDER BY Total_Quantity DESC;


-- 7. Top 10 Cities by Revenue

SELECT TOP 10
    Customer_City,
    SUM(Net_Sales) AS Total_Revenue
FROM Orders_Clean_SQL
GROUP BY Customer_City
ORDER BY Total_Revenue DESC;


-- 8. Top 10 Customers by Revenue

SELECT TOP 10
    Customer_ID,
    SUM(Net_Sales) AS Total_Revenue
FROM Orders_Clean_SQL
GROUP BY Customer_ID
ORDER BY Total_Revenue DESC;


-- 9. Discount Analysis

SELECT
    Discount_Pct,
    SUM(Net_Sales) AS Total_Revenue,
    SUM(Quantity) AS Total_Quantity
FROM Orders_Clean_SQL
GROUP BY Discount_Pct
ORDER BY Discount_Pct DESC;


-- 10. Monthly Sales Performance

SELECT
    YEAR(Order_Date) AS Order_Year,
    MONTH(Order_Date) AS Order_Month,
    SUM(Net_Sales) AS Total_Revenue,
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM Orders_Clean_SQL
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Order_Year, Order_Month;
