--Magnitude Analysis--
/* ============================================================
   📊 Magnitude Analysis Summary
   ------------------------------------------------------------
   Purpose: To measure revenue and profit magnitude across 
   countries, categories, and subcategories.

   ✅ Sales by Country → Identifies strongest markets by revenue.
   ✅ Sales by Category/Subcategory → Reveals product demand scale.
   ✅ Profit by Category → Highlights margin drivers vs volume sellers.
   ✅ Profit by Country → Shows geographic profitability distribution.

   Business Value:
   - Pinpoints where revenue is highest and where profit is strongest.
   - Distinguishes demand vs profitability for smarter strategy.
   - Provides actionable insights for market expansion & product focus.
   ============================================================ */

--Total Sales By Country-=

SELECT  
	c.Country,
	SUM(p.Unit_Price_USD * s.Quantity) AS Total_Revenue
FROM Sales s
JOIN Products p
ON s.ProductKey = p.ProductKey
JOIN Customers c
ON c.CustomerKey = s.CustomerKey
GROUP BY c.Country
ORDER BY Total_Revenue DESC

--Total Sales By Category--

SELECT  
	Category,
	SUM(p.Unit_Price_USD * s.Quantity) AS Total_Revenue
FROM Sales s
JOIN Products p
ON s.ProductKey = p.ProductKey
GROUP BY Category
ORDER BY Total_Revenue DESC

--Total Sales By SubCategory--

SELECT  
	Subcategory,
	SUM(p.Unit_Price_USD * s.Quantity) AS Total_Revenue
FROM Sales s
JOIN Products p
ON s.ProductKey = p.ProductKey
GROUP BY Subcategory
ORDER BY Total_Revenue DESC

--Total Profit By Category--
SELECT  
	Category,
	SUM(p.Unit_Price_USD * s.Quantity) AS Total_Revenue,
	SUM(p.Unit_Cost_USD * s.Quantity) AS Total_Cost,
    SUM((p.Unit_Price_USD - p.Unit_Cost_USD) * s.Quantity) AS Total_Profit
FROM Sales s
JOIN Products p
ON s.ProductKey = p.ProductKey
GROUP BY Category
ORDER BY Total_Profit DESC

--Total Profit By Country--
SELECT  
	Country,
	SUM(p.Unit_Price_USD * s.Quantity) AS Total_Revenue,
	SUM(p.Unit_Cost_USD * s.Quantity) AS Total_Cost,
    SUM((p.Unit_Price_USD - p.Unit_Cost_USD) * s.Quantity) AS Total_Profit
FROM Sales s
JOIN Products p
ON s.ProductKey = p.ProductKey
JOIN Customers c
ON c.CustomerKey = s.CustomerKey
GROUP BY Country
ORDER BY Total_Profit DESC


/*
SELECT  
	Category,
	FORMAT(SUM(p.Unit_Price_USD * s.Quantity) ,'N2') AS [Total Revenue (USD)]
FROM Sales s
JOIN Products p
ON s.ProductKey = p.ProductKey
GROUP BY Category
ORDER BY SUM(p.Unit_Price_USD * s.Quantity) DESC
*/


SELECT  
	c.Country,
	FORMAT(SUM(p.Unit_Price_USD * s.Quantity),'N2')  AS [Total Revenue (USD)]
FROM Sales s
JOIN Products p
ON s.ProductKey = p.ProductKey
JOIN Customers c
ON c.CustomerKey = s.CustomerKey
GROUP BY c.Country
ORDER BY SUM(p.Unit_Price_USD * s.Quantity) DESC
