--Customer Report--
/* ============================================================
   👥 Customer Report – Summary
   ------------------------------------------------------------
   - Built a customer‑level report by joining Sales, Customers,
     and Products tables into a unified dataset.
   - Aggregated key metrics: total revenue, total orders,
     total products purchased, total quantity, average order value,
     lifespan days, and first/last order dates , average monthly spend,
     average order gap days
   - Segmented customers into VIP, Regular, and New tiers
     based purely on revenue thresholds (≥20k, ≥4k, <4k).
   - Ordered results by revenue to highlight top contributors.

   Business Insight:
   This report transforms raw transactional data into clear
   customer profiles. It reveals high‑value VIPs driving the
   majority of revenue, a stable base of Regular customers,
   and New customers representing growth potential.
   ============================================================ */


WITH Base_Query AS  (
SELECT 
c.CustomerKey,
c.Name,
c.Country,
c.City,
c.Gender,
DATEDIFF(YEAR,c.Birthday,GETDATE()) AS Customer_Age,
s.Order_Number,
s.Quantity,
S.Order_Date,
P.Unit_Price_USD,
p.ProductKey
FROM Sales s
LEFT JOIN Customers c
ON s.CustomerKey = c.CustomerKey
LEFT JOIN Products p
ON s.ProductKey = p.ProductKey
),

Customer_Aggregations AS (
SELECT 
CustomerKey,
Name,
Country,
City,
Customer_Age,
DATEDIFF(DAY,MIN(Order_Date),MAX(Order_Date)) AS Lifespan_Days,
MIN(Order_Date) AS First_Order_Date,
MAX(Order_Date) AS Last_Order_Date,
COUNT(DISTINCT Order_Number) AS Total_Orders,
SUM(Quantity * Unit_Price_USD) AS Total_Revenue,
SUM(Quantity) AS Total_Quantity,
COUNT(DISTINCT ProductKey) AS Total_Products,
CAST(SUM(Quantity * Unit_Price_USD) / NULLIF(COUNT(DISTINCT Order_Number),0) AS DECIMAL(10,2)) AS Avg_Order_Value,
CAST(SUM(Quantity * Unit_Price_USD)/ NULLIF((DATEDIFF(DAY,MIN(Order_Date),MAX(Order_Date))/ 30.0), 0) AS DECIMAL (10,2)) AS Avg_Monthly_Spend,
CAST(CAST(DATEDIFF(DAY, MIN(Order_Date), MAX(Order_Date)) AS DECIMAL(10,2)) / NULLIF(COUNT(DISTINCT Order_Number) - 1, 0) 
AS int) AS Avg_Order_Gap_Days,
-- Note: Data is historical (orders up to 2021). Recency_Days will be
-- large for all customers and should not be used for active/lost classification.
DATEDIFF(day,MAX(Order_Date),GETDATE()) AS Recency_Days
FROM Base_Query
GROUP BY 
CustomerKey,
Name,
Country,
City,
Customer_Age
),

Final_Report AS (
SELECT 
CustomerKey,
Name,
Country,
City,
Customer_Age,
CASE
    WHEN Total_Revenue >= 20000 THEN 'High Value'
    WHEN Total_Revenue >= 4000  THEN 'Medium Value'
    ELSE 'Low Value'
END AS Customer_Segment,
Total_Revenue,
Avg_Order_Value,
Avg_Monthly_Spend,
Avg_order_gap_days,
Total_Orders,
Total_Quantity,
Total_Products,
Lifespan_Days,
First_Order_Date,
Last_Order_Date 
FROM Customer_Aggregations
)

SELECT *
FROM Final_Report
ORDER BY Total_Revenue DESC




----For Documentation-----------------------------------------------------------------------------------


WITH Base_Query AS  (
SELECT 
c.CustomerKey,
c.Name,
c.Country,
c.City,
c.Gender,
DATEDIFF(YEAR,c.Birthday,GETDATE()) AS Age,
s.Order_Number,
s.Quantity,
S.Order_Date,
P.Unit_Price_USD,
p.ProductKey
FROM Sales s
LEFT JOIN Customers c
ON s.CustomerKey = c.CustomerKey
LEFT JOIN Products p
ON s.ProductKey = p.ProductKey
),

Customer_Aggregations AS (
SELECT 
CustomerKey,
Name,
Country,
City,
Age,
DATEDIFF(DAY,MIN(Order_Date),MAX(Order_Date)) AS [Customer Lifespan (Days)],
MIN(Order_Date) AS [First Purchase Date],
MAX(Order_Date) AS [Last Purchase Date],
COUNT(DISTINCT Order_Number) AS Orders,
SUM(Quantity * Unit_Price_USD) AS [Total Revenue (USD)],
SUM(Quantity) AS [Quantity Purchased],
COUNT(DISTINCT ProductKey) AS [Products Purchased],
CAST(SUM(Quantity * Unit_Price_USD) / NULLIF(COUNT(DISTINCT Order_Number),0) AS DECIMAL(10,2)) AS [Average Order Value (USD)],
CAST(
    CASE 
        WHEN DATEDIFF(DAY, MIN(Order_Date), MAX(Order_Date)) = 0 THEN SUM(Quantity * Unit_Price_USD)
        ELSE SUM(Quantity * Unit_Price_USD) / (DATEDIFF(DAY, MIN(Order_Date), MAX(Order_Date)) / 30.0)
    END
AS DECIMAL(10,2)) AS [Average Monthly Spend (USD)],
CASE 
    WHEN COUNT(DISTINCT Order_Number) = 1 THEN 0
    ELSE CAST(
        CAST(DATEDIFF(DAY, MIN(Order_Date), MAX(Order_Date)) AS DECIMAL(10,2)) / 
        (COUNT(DISTINCT Order_Number) - 1) 
    AS INT)
END AS [Average Order Gap (Days)],
-- Note: Data is historical (orders up to 2021). Recency_Days will be
-- large for all customers and should not be used for active/lost classification.
DATEDIFF(day,MAX(Order_Date),GETDATE()) AS Recency_Days
FROM Base_Query
GROUP BY 
CustomerKey,
Name,
Country,
City,
Age
),

Final_Report AS (
SELECT 
Name,
Country,
City,
Age,
CASE
    WHEN [Total Revenue (USD)] >= 20000 THEN 'High Value'
    WHEN [Total Revenue (USD)] >= 4000  THEN 'Medium Value'
    ELSE 'Low Value'
END AS Customer_Segment,
FORMAT([Total Revenue (USD)],'N2') AS [Total Revenue (USD)],
FORMAT([Average Order Value (USD)],'N2') AS [Average Order Value (USD)],
FORMAT([Average Monthly Spend (USD)],'N2') AS [Average Monthly Spend (USD)],
[Average Order Gap (Days)],
Orders,
[Quantity Purchased],
[Products Purchased],
[Customer Lifespan (Days)],
[First Purchase Date],
[Last Purchase Date] 
FROM Customer_Aggregations
)


SELECT TOP 20 *
FROM Final_Report
ORDER BY CAST(REPLACE([Total Revenue (USD)], ',', '') AS DECIMAL(18,2)) DESC;

