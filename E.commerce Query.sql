--1 
SELECT COUNT(*) AS total_rows FROM Ecommerce_Sales;
SELECT COUNT(DISTINCT Customer_ID) AS unique_customers FROM Ecommerce_Sales;

--2 
SELECT 
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS missing_profit,
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS missing_sales
FROM Ecommerce_Sales;

SELECT Order_ID, COUNT(*) AS cnt
FROM Ecommerce_Sales
GROUP BY Order_ID
HAVING COUNT(*) > 1;
  
  --(2)
UPDATE Ecommerce_Sales
SET Profit = 0
WHERE Profit IS NULL;

--3
SELECT TOP 10 Product_Name, SUM(Sales) AS total_sales, SUM(Profit) AS total_profit
FROM Ecommerce_Sales
GROUP BY Product_Name
ORDER BY total_sales DESC;
 
--4
SELECT Category, Sub_Category, SUM(Sales) AS total_sales, SUM(Profit) AS total_profit
FROM Ecommerce_Sales
GROUP BY Category, Sub_Category
ORDER BY total_sales DESC;

--5
SELECT Region, SUM(Sales) AS total_sales, SUM(Profit) AS total_profit
FROM Ecommerce_Sales
GROUP BY Region
ORDER BY total_sales DESC;

--6
SELECT FORMAT(Order_Date, 'yyyy-MM') AS order_month,
       SUM(Sales) AS total_sales, SUM(Profit) AS total_profit
FROM Ecommerce_Sales
GROUP BY FORMAT(Order_Date, 'yyyy-MM')
ORDER BY order_month;

--7
SELECT Customer_ID, COUNT(Order_ID) AS orders_count
FROM Ecommerce_Sales
GROUP BY Customer_ID;

SELECT COUNT(*) AS repeat_customers
FROM (
    SELECT Customer_ID
    FROM Ecommerce_Sales
    GROUP BY Customer_ID
    HAVING COUNT(Order_ID) > 1
)