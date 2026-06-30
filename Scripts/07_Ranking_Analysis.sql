--Ranking Analysis--
/* ============================================================
   🏆 Ranking Analysis Summary
   ------------------------------------------------------------
   Purpose: To identify top and bottom performers across countries,
   customers, categories, and products.

   ✅ Top 3 Countries by Revenue → Shows strongest demand regions.
   ✅ Top 10 Customers by Spending → Highlights loyal, high-value clients.
   ✅ Top 3 Categories by Profit → Focuses on margin-driving categories.
   ✅ Bottom 5 Products by Sales → Flags weak demand items for action.
   ✅ Zero-Sales Products → Identifies dead stock for inventory cuts.

   Business Value:
   - Distinguishes growth opportunities vs inefficiencies.
   - Connects customer loyalty, market strength, and product health.
   - Provides actionable insights for expansion, retention, and optimization.
   ============================================================ */


--Top 3 Countries with Revenue--
/* This reveals where demand is strongest, guiding strategic expansion and supply chain prioritization. */

SELECT * FROM 
(
SELECT 
	RANK() OVER (ORDER BY SUM(s.Quantity * p.Unit_Price_USD) DESC) AS Countries_Rank,
	c.Country,
	SUM(s.Quantity * P.Unit_Price_USD) AS Total_Countries_Revenue
FROM Sales s
JOIN Customers c
ON s.CustomerKey = c.CustomerKey
JOIN Products p
ON s.ProductKey = p.ProductKey
GROUP BY c.country
)t
WHERE Countries_Rank <= 3;

--Top 10 Customers with the highest spending--
/* This highlights loyal, high‑value customers, enabling targeted retention and personalized marketing strategies.*/

SELECT * FROM (
SELECT 
	RANK() OVER (ORDER BY SUM(s.Quantity * p.Unit_Price_USD) DESC) AS Customers_Rank,
	c.CustomerKey,
	c.Name,
	SUM(s.Quantity * P.Unit_Price_USD) AS Total_Customer_Revenue
FROM Sales s
JOIN Customers c
ON s.CustomerKey = c.CustomerKey
JOIN Products p
ON s.ProductKey = p.ProductKey
GROUP BY c.CustomerKey,c.Name
)t
WHERE Customers_Rank <= 10


--Top 3 Categories with the most Profit--
/* This ensures focus on categories that drive margin, aligning business efforts with profitability rather than just sales volume.*/

SELECT * FROM (
SELECT 
	RANK() OVER (ORDER BY SUM(s.Quantity * p.Unit_Price_USD) DESC) AS Categories_Rank,
	Category,
	SUM(p.Unit_Price_USD * s.Quantity) AS Total_Revenue,
	SUM(p.Unit_Cost_USD * s.Quantity) AS Total_Cost,
    SUM((p.Unit_Price_USD - p.Unit_Cost_USD) * s.Quantity) AS Total_Profit
FROM Sales s
JOIN Products p
ON s.ProductKey = p.ProductKey
GROUP BY Category
)t
WHERE Categories_Rank <= 3


--Bottom 5 Products by Sales(Quantity Sold)--
/*This highlights products with the lowest demand, helping the business decide whether to discontinue, re‑price, or promote them*/

SELECT TOP 5
	P.Product_Name,
	SUM(S.Quantity) As Products_Sold
FROM Sales s
LEFT JOIN Products P
ON s.ProductKey = p.ProductKey
GROUP BY P.Product_Name
ORDER BY Products_Sold 


--Product With Zero Sales--
/* This identifies dead stock that generated no demand, helping the business cut losses and optimize inventory.*/

SELECT 
    p.Product_Name,
    COALESCE(SUM(s.Quantity), 0) AS Total_Quantity_Sold
FROM Products p
LEFT JOIN Sales s
ON p.ProductKey = s.ProductKey
GROUP BY p.Product_Name
HAVING COALESCE(SUM(s.Quantity), 0) = 0;



