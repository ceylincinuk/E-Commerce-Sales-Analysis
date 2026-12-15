-- Project: E-Commerce Sales Analysis
-- Tool: Microsoft SQL Server
-- Phase 1: Data Quality Check

USE E_Ticaret;

-- 1. Preview the dataset

/* SELECT TOP 10 *
FROM Orders_Clean_SQL; */

-- 2. Count total records

/* select count(*) as Total_Records from Orders_Clean_SQL */


-- 3. Examine column names and data types

/* SELECT COLUMN_NAME, DATA_TYPE, IS_NULLABLE, CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Orders_Clean_SQL'; */



-- 4. Check missing values in key columns

 /* select 
count(*)- count(Order_ID) as Missing_Order_ID,
count(*)- count(Customer_ID) as Missing_Customer_ID,
count(*)- count(Product_ID) as Missing_Product_ID,
count(*)- count(Product_Category) as Missing_Product_Category,
count(*)- count(Order_Date) as Missing_Order_Date,
count(*)- count(Quantity) as Missing_Quantity,
count(*)- count(Unit_Price) as Missing_Unit_Price,
count(*)- count(Net_Sales) as Missing_Net_Sales
from Orders_Clean_SQL
*/


-- 5. Check duplicate order IDs

/* select Order_ID,count(*) as Record_Count
from Orders_Clean_SQL
group by Order_ID
HAVING COUNT(*) > 1
order by Record_Count desc
*/


-- 6. Check duplicate order and product combinations
/* select Order_ID, Product_ID, count(*) as Record_Count
from Orders_Clean_SQL
group by Order_ID, Product_ID
HAVING COUNT(*) > 1
order by Record_Count desc
*/

-- 7. Check negative and invalid values
/* select Order_ID, Unit_Price, Quantity, Net_Sales, Shipping_Cost
from Orders_Clean_SQL
where Unit_Price<=0 or Quantity<=0 or Net_Sales<0 or Shipping_Cost<0
*/


-- 8. Examine discount rate distribution

/* select
min(Discount_Pct) as Min_Discount,
max(Discount_Pct) as Max_Discount,
avg(Discount_Pct) as Avg_Discount
from Orders_Clean_SQL
*/

-- 9. Check invalid discount rates
/* select Order_ID,Discount_Pct
from Orders_Clean_SQL
where Discount_Pct<0 or Discount_Pct>100
*/

-- 10. Examine the date range of the dataset
/* select min(Order_Date) as First_Order_Date,
max(Order_Date) as Last_Order_Date
from Orders_Clean_SQL
*/


-- 11. Calculate the duration of the dataset

/*select
min(Order_Date) as First_Order_Date, 
max(Order_Date) as Last_Order_Date,
DATEDIFF(day,min(Order_Date),max(Order_Date)) as Total_Days
from Orders_Clean_SQL
*/



-- 12. Count unique customers and products
/*
select count(*) as Total_Records,
count(distinct Customer_ID) as Unique_Customers,
count(distinct Product_ID) as Unique_Products
from Orders_Clean_SQL
*/
 


