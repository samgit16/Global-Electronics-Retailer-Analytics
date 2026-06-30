--Part To Whole Analysis--

--1. Revenue Contribution by Category--

/* ============================================================
   📊 Revenue Contribution by Category – Summary
   ------------------------------------------------------------
   - Calculated total revenue for each category.
   - Computed each category’s share of overall revenue.
   - Expressed contribution as a percentage of the total.

   Business Insight:
   This analysis shows how revenue is distributed
   across categories, highlighting dominant contributors
   and revealing dependency risks on a few segments.
   ============================================================ */

WITH CategorySales AS (
SELECT
    p.Category,
    SUM(Quantity * Unit_Price_USD) AS Total_Revenue
FROM Sales s
LEFT JOIN Products p
ON s.ProductKey = p.ProductKey
GROUP BY p.Category
)

SELECT
    Category,
    SUM(Total_Revenue) OVER() AS Total_Revenue,
    CONCAT(ROUND((CAST(Total_Revenue AS FLOAT) / SUM(Total_Revenue) OVER()) * 100, 2),'%'
) AS percentage_of_total
FROM CategorySales
ORDER BY Total_Revenue DESC


--2 Profit Contribution By Category--

/* ============================================================
   💵 Profit Contribution by Category – Summary
   ------------------------------------------------------------
   - Calculated total profit for each product category.
   - Computed each category’s share of overall profit.
   - Expressed contribution as a percentage of the total.

   Business Insight:
   This analysis highlights margin concentration,
   showing that categories like Computers and Home
   Appliances dominate profitability, while others
   contribute modestly. It reveals dependency on
   high‑margin segments and opportunities to improve
   weaker categories.
   ============================================================ */


WITH CategoryProfit AS (
SELECT
    p.Category,
    SUM((Unit_Price_USD - Unit_Cost_USD) * Quantity)AS Total_profit
FROM Sales s
LEFT JOIN Products p
ON s.ProductKey = p.ProductKey
GROUP BY p.Category
)

SELECT
    Category,
    SUM(Total_profit) OVER() AS Total_Profit,
    CONCAT(ROUND((CAST(Total_profit AS FLOAT) / SUM(Total_profit) OVER()) * 100, 2),'%'
) AS percentage_of_total
FROM CategoryProfit
ORDER BY Total_profit DESC;

--3 Revenue Contribution By Brands--
/* ============================================================
   🏷️ Revenue Contribution by Brand – Summary
   ------------------------------------------------------------
   - Calculated total revenue for each brand.
   - Computed each brand’s share of overall revenue.
   - Expressed contribution as a percentage of the total.

   Business Insight:
   This analysis highlights brand‑level revenue distribution,
   showing that a few dominant brands like Adventure Works
   and Contoso drive most of the business, while smaller
   brands contribute marginally.
   ============================================================ */

WITH BrandRevenue AS (
SELECT
    p.Brand,
     SUM(Quantity * Unit_Price_USD) AS Total_Revenue
FROM Sales s
LEFT JOIN Products p
ON s.ProductKey = p.ProductKey
GROUP BY p.Brand
)

SELECT
    Brand,
    SUM(Total_Revenue) OVER() AS overall_revenue,
    CONCAT(ROUND((CAST(Total_Revenue AS FLOAT) / SUM(Total_Revenue) OVER()) * 100, 2),'%'
) AS percentage_of_total
FROM BrandRevenue
ORDER BY Total_Revenue DESC


--For Documentation--
/*
WITH CategorySales AS (
SELECT
    p.Category,
    SUM(Quantity * Unit_Price_USD) AS Total_Revenue
FROM Sales s
LEFT JOIN Products p
ON s.ProductKey = p.ProductKey
GROUP BY p.Category
)

SELECT
    Category,
    CONCAT(ROUND((CAST(Total_Revenue AS FLOAT) / SUM(Total_Revenue) OVER()) * 100, 2),'%'
) AS [Revenue Contribution (%)]
FROM CategorySales
ORDER BY (CAST(Total_Revenue AS FLOAT) / SUM(Total_Revenue) OVER()) DESC
*/
