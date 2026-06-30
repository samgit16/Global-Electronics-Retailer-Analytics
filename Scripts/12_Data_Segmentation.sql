-- Data Segmentation--

/* ============================================================
   👥 Customer Value Segmentation – Summary
   ------------------------------------------------------------
   - Classified customers into High, Medium, and Low Value tiers
     based on total spending thresholds.
   - Counted the number of customers in each segment to reveal
     distribution across the base.

   Business Insight:
   The majority of customers fall in the Medium and Low Value tiers,
   while a smaller High Value group drives significant revenue.
   This highlights the need for retention strategies for top spenders
   and growth initiatives to uplift mid‑tier customers.
   ============================================================ */


WITH Customer_Info AS (
 SELECT 
	 c.CustomerKey,
	 c.Name,
	 SUM(Quantity * Unit_Price_USD) Total_Spending,
	 CASE 
		WHEN SUM(Quantity * Unit_Price_USD) > 10000 THEN 'High Value'
		WHEN SUM(Quantity * Unit_Price_USD) BETWEEN 2000 AND 10000 THEN 'Medium Value'
		WHEN SUM(Quantity * Unit_Price_USD) < 2000 THEN 'Low Value'
	END AS Customer_Segment
 FROM Sales s
 LEFT JOIN Customers c
 ON s.CustomerKey = c.CustomerKey
 LEFT JOIN Products p
 ON s.ProductKey = p.ProductKey
 GROUP BY C.CustomerKey, c.Name
 )

SELECT 
Customer_Segment,
COUNT(CustomerKey) AS Number_Of_Customers
FROM Customer_Info
GROUP BY Customer_Segment
ORDER BY Number_Of_Customers DESC


--Product Price Segmentation--
/* ============================================================
   💰 Product Price Segmentation – Summary
   ------------------------------------------------------------
   - Products classified into Budget (<$500), Mid‑Range ($500–$1,500),
     Premium ($1,500–$2,500), and High‑End (>$2,500) tiers.

   Business Insight:
   Budget products dominate (≈ 2,012), showing mass‑market focus and
   accessibility. Mid‑Range items (382) provide balanced affordability
   and quality. Premium (91) and High‑End (32) products, though fewer,
   deliver stronger margins and elevate brand prestige. 
   ============================================================ */

WITH Product_Info AS (
SELECT  
P.ProductKey,
P.Product_Name,
Unit_Price_USD,
CASE WHEN Unit_Price_USD < 500 THEN 'Budget'
	 WHEN Unit_Price_USD  BETWEEN 500 AND 1500 THEN 'Mid-Range'
	 WHEN Unit_Price_USD  BETWEEN 1500 AND 2500 THEN 'Premium'
	 ELSE 'High End'
END AS Product_Segment
FROM Products p
)

SELECT 
Product_Segment,
COUNT(ProductKey) AS Number_Of_Products
FROM Product_Info
GROUP BY Product_Segment
