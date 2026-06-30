--Cumulative Analysis--

--Running Total Revenue--
/* ============================================================
   💰 Running Total Revenue – Summary
   ------------------------------------------------------------
   - Revenue accumulates steadily from 2016 through 2019,
     reaching ~$45M by end of 2019.
   - From 2020 onward, monthly contributions shrink, slowing
     cumulative growth. By Feb‑2021, total revenue is ~$55M.

   Business Insight:
   Running totals highlight long‑term momentum. Strong growth
   until 2019 shows expansion, while the flattening curve which
   will require further investigation.
   ============================================================ */

SELECT 
	Months,
	Total_Revenue,
SUM(Total_Revenue) OVER(ORDER BY Months) Running_Total_Revenue
FROM (
SELECT
	DATETRUNC(month,s.Order_Date) Months,
	SUM(s.Quantity * p.Unit_Price_USD) Total_Revenue
FROM Sales s
LEFT JOIN Products p
ON s.ProductKey = p.ProductKey
GROUP BY DATETRUNC(month,Order_Date)
)t
ORDER BY Months

--Running Total Profit--
/* ============================================================
   💵 Running Total Profit – Summary
   ------------------------------------------------------------
   - Profit accumulates steadily from 2016 through 2019,
     reaching ~$26M by end of 2019.
   - From 2020 onward, monthly profit contributions shrink,
     slowing cumulative growth. By Feb‑2021, total profit is
     ~$32M.

   Business Insight:
   Running totals show strong profitability momentum until 2019,
   driven by consistent monthly gains. After 2020, the flatter curve indicates
   slower cumulative profit growth and marks a period suitable
   for further investigation..
   ============================================================ */

SELECT 
	Months,
	Total_Profit,
SUM(Total_Profit) OVER(ORDER BY Months) Running_Total_Profit
FROM (
SELECT
	DATETRUNC(month,s.Order_Date) Months,
	  SUM((p.Unit_Price_USD - p.Unit_Cost_USD) * s.Quantity) AS Total_Profit
FROM Sales s
LEFT JOIN Products p
ON s.ProductKey = p.ProductKey
GROUP BY DATETRUNC(month,Order_Date)
)t
ORDER BY Months

--Moving Average Revenue--
/* ============================================================
   📈 Moving Average Revenue – Summary
   ------------------------------------------------------------
   - The 3‑month moving average smooths out monthly ups and
     downs, showing the underlying revenue trend.
   - From 2016–2019, the moving average rises steadily, with
     clear seasonal peaks (especially year‑end months).
   - After early 2020, the moving average drops sharply and
     stays lower, reflecting weaker monthly performance.

   Business Insight:
   Unlike running totals, moving averages reveal the *true
   monthly trend*. Strong growth until 2019 shows momentum,
   while the post‑2020 decline highlights sustained slowdown.
   ============================================================ */

SELECT 
    Months,
    Total_Revenue,
    AVG(Total_Revenue) OVER (ORDER BY Months ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS Three_Month_Moving_Average
FROM (
    SELECT
        DATETRUNC(month,s.Order_Date) AS Months,
        SUM(s.Quantity * p.Unit_Price_USD) AS Total_Revenue
    FROM Sales s
    LEFT JOIN Products p
        ON s.ProductKey = p.ProductKey
    GROUP BY DATETRUNC(month, s.Order_Date)
) t
ORDER BY Months;

--Running Total Orders--

/* ============================================================
   📦 Running Total Orders – Summary
   ------------------------------------------------------------
   - Orders grow steadily from 2016 through 2019,
     crossing ~21K by end of 2019.
   - In 2020, monthly orders drop sharply, so the
     cumulative line flattens.
   - By Feb‑2021, total orders reach ~26K.

   Insight:
   Strong growth until 2019, then a clear slowdown
   after 2020.
   ============================================================ */

SELECT 
    Months,
    Total_Orders,
    SUM(Total_Orders) OVER(ORDER BY Months) AS Running_Total_Orders
FROM 
(
SELECT 
DATETRUNC(month,s.Order_Date) AS Months,
COUNT(DISTINCT Order_Number) AS Total_Orders
FROM Sales s
LEFT JOIN Products p
ON s.ProductKey = p.ProductKey
GROUP BY DATETRUNC(month,s.Order_Date)
)t
ORDER BY Months ASC



--For Documentation--
/*
SELECT TOP 5 
    Months AS [Month], 
    FORMAT(Total_Revenue, 'N2') AS [Monthly Revenue (USD)], 
    FORMAT(
        SUM(Total_Revenue) OVER (
            ORDER BY MonthDate        
        ), 'N2'
    ) AS [Running Total Revenue (USD)]
FROM (
    SELECT 
        DATETRUNC(month, s.Order_Date) AS MonthDate,
        FORMAT(DATETRUNC(month, s.Order_Date), 'MMM yyy') AS Months,
        SUM(s.Quantity * p.Unit_Price_USD)AS Total_Revenue
    FROM Sales s
    LEFT JOIN Products p ON s.ProductKey = p.ProductKey
    GROUP BY DATETRUNC(month, s.Order_Date)
) t
ORDER BY MonthDate;
*/