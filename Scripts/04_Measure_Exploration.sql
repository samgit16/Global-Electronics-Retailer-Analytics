--Measure Exploration--
/* ============================================================
   📈 Measure Exploration Summary
   ------------------------------------------------------------
   Purpose: To quantify overall business health through key metrics.

   ✅ Total Revenue → Measures financial performance.
   ✅ Total Orders → Indicates transaction volume.
   ✅ Total Products Sold → Captures demand scale.
   ✅ Total Customers → Shows customer base size.
   ✅ Total Countries Participation → Reflects global reach.

   Business Value:
   - Provides a snapshot of company performance.
   - Establishes baseline KPIs for deeper analysis.
   ============================================================ */

--Total Revenue--
SELECT 
ROUND(SUM(s.Quantity * p.Unit_Price_USD), 2) AS Total_Revenue_USD
FROM sales s
JOIN products p ON s.ProductKey = p.ProductKey
WHERE s.Currency_Code = 'USD'

--Total Orders Placed--
SELECT
COUNT(Order_Number) AS Total_Orders
FROM Sales

--Total Products Sold-
SELECT 
SUM(Quantity) AS Total_Products_Sold
FROM Sales

--Total Customers--
SELECT 
COUNT(CustomerKey) AS Total_Customers
FROM Customers

--Total Countries Participation--
SELECT 
COUNT(DISTINCT Country) AS Total_Countries
FROM Customers;

---For Documentation--
SELECT 'Total Revenue (USD)' AS Measure,
       FORMAT(SUM(s.Quantity * p.Unit_Price_USD), 'N2') AS Value
FROM Sales s
JOIN Products p ON s.ProductKey = p.ProductKey
WHERE s.Currency_Code = 'USD'
UNION ALL
SELECT 'Total Orders' AS Measure,
       FORMAT(COUNT(DISTINCT s.Order_Number), 'N0') AS Value
FROM Sales s
UNION ALL
SELECT 'Total Customers' AS Measure,
       FORMAT(COUNT(DISTINCT c.CustomerKey), 'N0') AS Value
FROM Customers c
UNION ALL
SELECT 'Total Products Sold' AS Measure,
       FORMAT(SUM(s.Quantity), 'N0') AS Value
FROM Sales s
UNION ALL
SELECT 'Countries Served' AS Measure,
       FORMAT(COUNT(DISTINCT c.Country), 'N0') AS Value
FROM Customers c;
