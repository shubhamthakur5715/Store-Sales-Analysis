-- create database sealse;
use sealse;


CREATE TABLE Sales (
    Category VARCHAR(50),
    City VARCHAR(50),
    Customer_Name VARCHAR(100),
    Discount DECIMAL(10, 2),
    OrderID VARCHAR(30),
    Manufacturer VARCHAR(50),
    Product_Name VARCHAR(150),
    Profit DECIMAL(10, 2),
    Quantity INT,
    Region VARCHAR(20),
    Sales DECIMAL(10, 2),
    Segment VARCHAR(30),
    ShipMode VARCHAR(30),
    State VARCHAR(50),
    SubCategory VARCHAR(50)
);

-- Start analyze

 --  Total revenue and Total profit for each Category
 
 SELECT Category, 
       SUM(Sales) AS Total_Sales, 
       SUM(Profit) AS Total_Profit
FROM Sales
GROUP BY Category;

-- 5 most profitable Products

SELECT Product_Name, SUM(Profit) AS Total_Profit
FROM Sales
GROUP BY Product_Name
ORDER BY Total_Profit DESC
LIMIT 5; 

--  average discount given per Region

SELECT Region, AVG(Discount) AS Avg_Discount
FROM Sales
GROUP BY Region;

-- orders were placed in each Segment

SELECT Segment, COUNT(DISTINCT OrderID) AS Order_Count
FROM Sales
GROUP BY Segment;

-- which country  highest total seles
-- country highest total seles

SELECT City, State, SUM(Sales) AS highest_Sales
FROM Sales
GROUP BY City, State
ORDER BY highest_Sales DESC
LIMIT 1;

-- all orders where the company loss
-- total order where company loss 

SELECT OrderID, Customer_Name, Product_Name, Profit
FROM Sales
WHERE Profit < 0
ORDER BY Profit ASC;

 -- total quantity sold per Manufacturer for the 'Technology'
 -- total qty for the Technology category
 
 SELECT Manufacturer, SUM(Quantity) AS Total_Units
FROM Sales
WHERE Category = 'Technology'
GROUP BY Manufacturer
ORDER BY Total_Units DESC;

--  customers who have placed more than 4 different orders.
-- Kis customer me 4 alag alag orders kiya hai 



SELECT Customer_Name, COUNT(DISTINCT OrderID) AS Order_Volume
FROM Sales
GROUP BY Customer_Name
HAVING Order_Volume > 4;
