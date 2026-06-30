--Performance Analysis--

--Revenue Performance by year--

/* ============================================================
   💹 Revenue Performance by Year – Summary
   ------------------------------------------------------------
   - Evaluates yearly revenue against both average and
     prior-year benchmarks to measure consistency and growth.
   - Flags each year as Growth, Decline, or Stable to
     highlight performance trends clearly.

   Insight:
   This analysis quantifies revenue momentum and stability,
   helping identify strong and weak years for strategic review.
   ============================================================ */

WITH OverallRevenue AS (
SELECT 
	YEAR(Order_Date) Order_Year,
	SUM(Quantity * Unit_Price_USD) AS Current_Total_Revenue
FROM Sales s
LEFT JOIN Products p 
ON s.ProductKey = p.ProductKey
GROUP BY YEAR(Order_Date)
)

SELECT 
	Order_Year,
	Current_Total_Revenue,
	AVG(Current_Total_Revenue) OVER() AS Average_Yearly_Revenue,
	Current_Total_Revenue - AVG(Current_Total_Revenue) OVER() AS Diff_From_Average,
	LAG(Current_Total_Revenue) OVER(ORDER BY Order_Year) AS Previous_Year_Revenue,
	Current_Total_Revenue - LAG(Current_Total_Revenue) OVER(ORDER BY Order_Year) AS YoY_Difference,
	CASE 
		WHEN Current_Total_Revenue > LAG(Current_Total_Revenue) OVER(ORDER BY Order_Year) THEN 'Growth'
		WHEN Current_Total_Revenue < LAG(Current_Total_Revenue) OVER(ORDER BY Order_Year) THEN 'Decline'
		ELSE 'Stable'
END AS YoY_Status
FROM OverallRevenue
ORDER BY Order_Year;


--2. YOY Profit Analysis--

/* ============================================================
   💵 Year Over Year Profit Analysis – Summary
   ------------------------------------------------------------
   - Measures yearly profit against the prior year to
     calculate both absolute and percentage changes.
   - Flags each year as Increase, Decrease, or No Change
     for quick performance interpretation.

   Business Insight:
   This analysis highlights profitability momentum,
   showing whether margins are strengthening, weakening,
   or holding steady year to year.
   ============================================================ */

WITH OverallProfit AS (
SELECT 
	YEAR(Order_Date) Order_Years,
	SUM(Unit_Price_USD - Unit_Cost_USD) * Quantity AS Current_Total_Profit
FROM Sales s
LEFT JOIN Products p
ON s.ProductKey = p.ProductKey
GROUP BY YEAR(Order_Date), Quantity
)

SELECT 
Order_Years,
Current_Total_Profit,
LAG(Current_Total_Profit) OVER (ORDER BY Order_Years) AS Previous_Year_Profit ,
Current_Total_Profit - LAG(Current_Total_Profit) OVER (ORDER BY Order_Years) AS YoY_Difference,
CASE 
	WHEN Current_Total_Profit > LAG(Current_Total_Profit) OVER (ORDER BY Order_Years) THEN 'Increase'	
	WHEN Current_Total_Profit < LAG(Current_Total_Profit) OVER (ORDER BY Order_Years) THEN 'Decrease'	
	ELSE 'No Change'
END AS Profit_Status,
CASE 
    WHEN LAG(Current_Total_Profit) OVER(ORDER BY Order_Years) IS NULL 
         THEN NULL
    ELSE CONCAT(
        CAST(
            (Current_Total_Profit - LAG(Current_Total_Profit) OVER(ORDER BY Order_Years)) 
            * 100.0 / LAG(Current_Total_Profit) OVER(ORDER BY Order_Years)AS DECIMAL(10,2)
        ),
        '%'
    )
END AS YoY_Growth_Percent
FROM OverallProfit;


-- 3. Category Performance-- 
/* ============================================================
   📦 Category Performance – Summary
   ------------------------------------------------------------
   - Calculated total revenue for each product category.
   - Compared category totals against the overall average.
   - Ranked categories and flagged Above/Below Average.

   Business Insight:
   This analysis highlights revenue concentration,
   showing which categories act as growth drivers
   and which underperform relative to peers.
   ============================================================ */

WITH CategoryMetrics AS (
SELECT 
p.Category Category,
SUM(Quantity * Unit_Price_USD) AS Total_Revenue
FROM Sales s
LEFT JOIN Products p
ON s.ProductKey = p.ProductKey
GROUP BY p.Category
)

SELECT 
	RANK() OVER(ORDER BY Total_Revenue DESC) Ranking,
	Category,
	Total_Revenue,
	AVG(Total_Revenue) OVER() Average_Total_Revenue ,
	Total_Revenue - AVG(Total_Revenue) OVER() AS Difference,
	CASE WHEN Total_Revenue > AVG(Total_Revenue) OVER()  THEN 'Above Avg'
	ELSE 'Below Avg'
END AS Category_Status
FROM CategoryMetrics
ORDER BY Total_Revenue DESC


--For Documentation--
/*
WITH OverallRevenue AS (
    SELECT 
        YEAR(Order_Date) Order_Year,
        SUM(Quantity * Unit_Price_USD) AS Current_Total_Revenue
    FROM Sales s
    LEFT JOIN Products p 
    ON s.ProductKey = p.ProductKey
    GROUP BY YEAR(Order_Date)
)

SELECT 
    Order_Year AS [Year],
    FORMAT(Current_Total_Revenue, 'N2')AS [Revenue (USD)],
    FORMAT(AVG(Current_Total_Revenue) OVER(), 'N2') AS [Average Revenue (USD)],
    FORMAT(Current_Total_Revenue - AVG(Current_Total_Revenue) OVER(), 'N2')AS [Difference from Average (USD)],
    ISNULL(FORMAT(LAG(Current_Total_Revenue) OVER(ORDER BY Order_Year), 'N2'), 'N/A')AS [Previous Year Revenue (USD)],
    ISNULL(FORMAT(Current_Total_Revenue - LAG(Current_Total_Revenue) OVER(ORDER BY Order_Year), 'N2'), 'N/A') AS [YoY Revenue Change (USD)],
    
  CASE
    WHEN LAG(Current_Total_Revenue) OVER(ORDER BY Order_Year) IS NULL
        THEN 'Baseline'
    WHEN Current_Total_Revenue > LAG(Current_Total_Revenue) OVER(ORDER BY Order_Year)
        THEN 'Growth'
    WHEN Current_Total_Revenue < LAG(Current_Total_Revenue) OVER(ORDER BY Order_Year)
        THEN 'Decline'
    ELSE 'No Change'  
    END AS [Performance Status]
 
FROM OverallRevenue
ORDER BY Order_Year;
*/