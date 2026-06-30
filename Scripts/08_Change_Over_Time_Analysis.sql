--Changes Over Time Analysis--

   --Revenue by Year--
/* ============================================================
   💰 Revenue by Year – Observations
   ------------------------------------------------------------
   - 2016 → 2017: Modest growth, steady improvement.
   - 2018 → 2019: Strong surge, peak expansion phase.
   - 2020 → 2021: Sharp decline, major downturn.

   Business Insight:
   Revenue peaked in 2019, then dropped sharply afterward.
   Indicates a turning point requiring diagnostic analysis.
   ============================================================ */

SELECT
	YEAR(Order_Date) Order_Year,
	SUM(s.Quantity * p.Unit_Price_USD) Total_Revenue
FROM Sales s
LEFT JOIN Products p
ON s.ProductKey = p.ProductKey
GROUP BY YEAR(Order_Date)
ORDER BY YEAR(Order_Date);

--Profit by Year--
/* ============================================================
   💵 Profit by Year –  Observations
   ------------------------------------------------------------
   - 2016 → 2017: Slight improvement, stable profitability.
   - 2018 → 2019: Strong upward trend, peak profit years.
   - 2020 → 2021: Sharp decline, profitability weakened.

   Business Insight:
   Profit grew steadily until 2019, indicating strong cost
   control and revenue expansion. Post‑2019, margins fell
   significantly,requiring further investigation.
   ============================================================ */

SELECT
	YEAR(Order_Date) Order_Year,
    SUM((p.Unit_Price_USD - p.Unit_Cost_USD) * s.Quantity) AS Total_Profit
FROM Sales s
LEFT JOIN Products p
ON s.ProductKey = p.ProductKey
GROUP BY YEAR(Order_Date)
ORDER BY YEAR(Order_Date);

--Order by Month--

/* ============================================================
   📦 Orders by Month – Observation
   ------------------------------------------------------------
   - 2016 → 2019: Consistent growth in monthly orders, peaking
     in late 2019 (Dec highest). Indicates strong seasonal demand
     and expanding customer base.

   - 2020 → 2021: Noticeable decline in monthly orders, especially
     mid‑2020 onward. Suggests market slowdown or external impact.

   Business Insight:
   Orders show clear seasonality with December spikes each year.
   The upward trend until 2019 shows business expansion, while
   the drop after 2020 signals reduced activity or market pressure.
   ============================================================ */

SELECT  
FORMAT(DATETRUNC(month,Order_Date),'yyyy-MMM') Order_Month,
COUNT(DISTINCT Order_Number) Total_Orders
FROM Sales
GROUP BY DATETRUNC(month, Order_Date)
ORDER BY DATETRUNC(month, Order_Date);

--Quantity Sold by Year--
/* ============================================================
   📦 Quantity Sold by Year – Observation
   ------------------------------------------------------------
   - 2016–2019: Steady rise, peak in 2019.
   - 2020–2021: Sharp fall in sales volume.

   Insight:
   Demand grew until 2019, then dropped sharply,
   reflecting a slowdown after strong growth.
   ============================================================ */

SELECT
	YEAR(Order_Date) Order_Year,
	SUM(s.Quantity) Quantity_Sold
FROM Sales s
LEFT JOIN Products p
ON s.ProductKey = p.ProductKey
GROUP BY YEAR(Order_Date)
ORDER BY YEAR(Order_Date);




/*
SELECT
	YEAR(Order_Date) [Years Served],
	FORMAT(SUM(s.Quantity * p.Unit_Price_USD),'N2') AS  [Total Revenue (USD)]
FROM Sales s
LEFT JOIN Products p
ON s.ProductKey = p.ProductKey
GROUP BY YEAR(Order_Date)
ORDER BY YEAR(Order_Date);
*/