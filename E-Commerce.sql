CREATE DATABASE ecommerce_analysis;

USE ecommerce_analysis;

CREATE TABLE ecommerce (
    Row_ID INT,
    Order_ID VARCHAR(30),
    Order_Date DATE,
    Ship_Date DATE,
    Ship_Mode VARCHAR(30),
    Customer_ID VARCHAR(30),
    Customer_Name VARCHAR(100),
    Segment VARCHAR(30),
    Country VARCHAR(50),
    City VARCHAR(50),
    State VARCHAR(50),
    Postal_Code VARCHAR(20),
    Region VARCHAR(30),
    Product_ID VARCHAR(30),
    Category VARCHAR(50),
    Sub_Category VARCHAR(50),
    Product_Name VARCHAR(255),
    Sales DECIMAL(12,2),
    Quantity INT,
    Discount DECIMAL(5,2),
    Profit DECIMAL(12,2)
);



SELECT COUNT(*) AS Total_Records
FROM ecommerce;

SELECT * FROM ecommerce LIMIT 5;

DESCRIBE ecommerce;

ALTER TABLE ecommerce
MODIFY Order_Date VARCHAR(30),
MODIFY Ship_Date VARCHAR(30);


SHOW WARNINGS;

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(Order_ID) AS Valid_Orders,
    SUM(Sales) AS Total_Sales
FROM ecommerce;



SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT Row_ID) AS Unique_Rows,
    MIN(Row_ID) AS First_Row,
    MAX(Row_ID) AS Last_Row
FROM ecommerce;


SELECT VERSION();

SET SESSION cte_max_recursion_depth = 10000;
WITH RECURSIVE numbers AS (
    SELECT 1 AS Row_ID
    UNION ALL
    SELECT Row_ID + 1
    FROM numbers
    WHERE Row_ID < 9994
)
SELECT numbers.Row_ID
FROM numbers
LEFT JOIN ecommerce
ON numbers.Row_ID = ecommerce.Row_ID
WHERE ecommerce.Row_ID IS NULL;


ALTER TABLE ecommerce
MODIFY Sales DECIMAL(15,3),
MODIFY Profit DECIMAL(15,3),
MODIFY Discount DECIMAL(6,3);

TRUNCATE TABLE ecommerce;

SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    COUNT(*) AS Total_Orders
FROM ecommerce;


SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    COUNT(*) AS Total_Records
FROM ecommerce;

SELECT
    Category,
    SUM(Sales) AS Total_Sales
FROM ecommerce
GROUP BY Category
ORDER BY Total_Sales DESC;

SELECT
    Category,
    SUM(Profit) AS Total_Profit
FROM ecommerce
GROUP BY Category
ORDER BY Total_Profit DESC;

SELECT
    Region,
    SUM(Sales) AS Total_Sales
FROM ecommerce
GROUP BY Region
ORDER BY Total_Sales DESC;

SELECT
    Region,
    SUM(Profit) AS Total_Profit
FROM ecommerce
GROUP BY Region
ORDER BY Total_Profit DESC;

SELECT
    Sub_Category,
    SUM(Profit) AS Total_Profit
FROM ecommerce
GROUP BY Sub_Category
ORDER BY Total_Profit DESC;

SELECT
    Product_Name,
    SUM(Profit) AS Total_Profit
FROM ecommerce
GROUP BY Product_Name
ORDER BY Total_Profit DESC
LIMIT 10;

SELECT
    Product_Name,
    SUM(Profit) AS Total_Profit
FROM ecommerce
GROUP BY Product_Name
ORDER BY Total_Profit ASC
LIMIT 10;

SELECT
    Segment,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM ecommerce
GROUP BY Segment
ORDER BY Total_Sales DESC;


SELECT
    DATE_FORMAT(Order_Date, '%Y-%m') AS Month,
    SUM(Sales) AS Monthly_Sales
FROM ecommerce
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY Month;

SELECT
    DATE_FORMAT(Order_Date, '%Y-%m') AS Month,
    SUM(Profit) AS Monthly_Profit
FROM ecommerce
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY Month;

SELECT
    Discount,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM ecommerce
GROUP BY Discount
ORDER BY Discount;


SELECT
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND(
        SUM(Profit) / SUM(Sales) * 100, 2
    ) AS Profit_Margin_Percent
FROM ecommerce
GROUP BY Region
ORDER BY Profit_Margin_Percent DESC;


SELECT
    Customer_Name,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM ecommerce
GROUP BY Customer_Name
ORDER BY Total_Sales DESC
LIMIT 10;

SELECT
    Ship_Mode,
    COUNT(*) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM ecommerce
GROUP BY Ship_Mode
ORDER BY Total_Sales DESC;

SELECT
    State,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM ecommerce
GROUP BY State
ORDER BY Total_Sales DESC
LIMIT 10;

SELECT
    Category,
    Sub_Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM ecommerce
GROUP BY Category, Sub_Category
ORDER BY Total_Profit DESC;


SELECT
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(
        SUM(Sales) / COUNT(DISTINCT Order_ID), 2
    ) AS Average_Order_Value
FROM ecommerce;


SELECT
    YEAR(Order_Date) AS Year,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM ecommerce
GROUP BY YEAR(Order_Date)
ORDER BY Year;


SELECT
    Customer_Name,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Sales) AS Total_Sales
FROM ecommerce
GROUP BY Customer_Name
HAVING COUNT(DISTINCT Order_ID) > 1
ORDER BY Total_Orders DESC;


SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT Row_ID) AS Unique_Row_IDs,
    COUNT(*) - COUNT(DISTINCT Row_ID) AS Duplicate_Row_IDs,
    MIN(Row_ID) AS First_Row_ID,
    MAX(Row_ID) AS Last_Row_ID
FROM ecommerce;