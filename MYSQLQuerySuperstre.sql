USE superstore_db;

SELECT * FROM superstore;


# Check Order Date
SELECT `Order Date`
FROM superstore
LIMIT 5;


# Total Sales
SELECT SUM(Sales) AS Total_Sales
FROM superstore;


# Total Profit
SELECT SUM(Profit) AS Total_Profit
FROM superstore;


# Total Quantity
SELECT SUM(Quantity) AS Total_Quantity
FROM superstore;


# Average Discount
SELECT AVG(Discount) AS Average_Discount
FROM superstore;


# Total Orders
SELECT COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM superstore;


# Category-Wise Sales
SELECT Category,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;


# Category-Wise Profit
SELECT Category,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Category
ORDER BY Total_Profit DESC;


# Category-Wise Average Discount
SELECT Category,
AVG(Discount) AS Average_Discount
FROM superstore
GROUP BY Category
ORDER BY Average_Discount DESC;


# Category-Wise Sales + Profit
SELECT Category,
SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;


# Category-Wise Sales + Profit + Quantity
SELECT Category,
SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit,
SUM(Quantity) AS Total_Quantity
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;


# Sub-Category-Wise Sales
SELECT `Sub-Category`,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY `Sub-Category`
ORDER BY Total_Sales DESC;


# Sub-Category-Wise Profit
SELECT `Sub-Category`,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY `Sub-Category`
ORDER BY Total_Profit DESC;


# Region-Wise Sales
SELECT Region,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;


# Region-Wise Profit
SELECT Region,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Region
ORDER BY Total_Profit DESC;


# Segment-Wise Sales
SELECT Segment,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Segment
ORDER BY Total_Sales DESC;


# Segment-Wise Sales + Profit
SELECT Segment,
SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Segment
ORDER BY Total_Sales DESC;


# Year-Wise Sales
SELECT 
YEAR(STR_TO_DATE(`Order Date`, '%d-%m-%Y')) AS Order_Year,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY YEAR(STR_TO_DATE(`Order Date`, '%d-%m-%Y'))
ORDER BY Order_Year;


# Monthly Sales
SELECT 
YEAR(STR_TO_DATE(`Order Date`, '%d-%m-%Y')) AS Order_Year,
MONTH(STR_TO_DATE(`Order Date`, '%d-%m-%Y')) AS Order_Month,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY 
YEAR(STR_TO_DATE(`Order Date`, '%d-%m-%Y')),
MONTH(STR_TO_DATE(`Order Date`, '%d-%m-%Y'))
ORDER BY Order_Year, Order_Month;


# Ship Mode Analysis
SELECT `Ship Mode`,
COUNT(DISTINCT `Order ID`) AS Total_Orders,
SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY `Ship Mode`
ORDER BY Total_Sales DESC;


# Top 10 Products by Sales
SELECT `Product Name`,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;


# Top 10 Customers by Sales
SELECT `Customer Name`,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;


# State-Wise Sales
SELECT State,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY State
ORDER BY Total_Sales DESC;


# State-Wise Profit
SELECT State,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY State
ORDER BY Total_Profit DESC;


# Negative Profit Products
SELECT `Product Name`,
SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY `Product Name`
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC;