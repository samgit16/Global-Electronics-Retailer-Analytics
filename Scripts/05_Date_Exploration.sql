---Date Exploration---
/* ============================================================
   ⏳ Date Exploration Summary
   ------------------------------------------------------------
   Purpose: To analyze temporal aspects of the business dataset.

   ✅ Business Time Span → Earliest & latest orders, total years.
   ✅ Delivery Timeline → Start & end of delivery records.
   ✅ Customer Demographics → Age range of customers.
   ✅ Store History → Oldest vs newest store openings.
   ✅ Exchange Rate Coverage → Time span of currency data.

   Business Value:
   - Reveals historical depth and continuity of operations.
   - Connects customer, store, and financial timelines.
   - Provides context for trend and growth analysis.
   ============================================================ */

--1. Business Time Span--

--Earliest Order Date-- 
SELECT 
MIN(Order_Date) AS Earliest_Order_Date
FROM Sales

--Latest Order Date--
SELECT 
MAX(Order_Date) AS Latest_Order_Date
FROM Sales

--Total years of business data--
SELECT
DATEDIFF(YEAR,MIN(Order_Date),MAX(Order_Date)) AS Business_Age_Years
FROM Sales

--2. Delivery Timeline--
--Earliest Delivery Date-- “When did we start delivering?”

SELECT 
MIN(Delivery_Date) AS Earliest_Delivery_Date
FROM Sales
WHERE Delivery_Date IS NOT NULL 

--Latest Delivery Date -- "When did we last deliver?”

SELECT 
MAX(Delivery_Date) AS Latest_Delivery_Date
FROM Sales
WHERE Delivery_Date IS NOT NULL

--3. Customer Demographics--

--Age--
SELECT 
DATEDIFF(year,Birthday,GETDATE()) AS Age
FROM Customers

--Youngest Customer
SELECT 
MIN(DATEDIFF(year,Birthday,GETDATE())) Youngest_Customer_Age
FROM Customers

--Oldest Customer
SELECT 
MAX(DATEDIFF(year,Birthday,GETDATE())) Oldest_Customer_Age
FROM Customers

--4. Store History-- "This tells us whether the company has been expanding over time."

--Oldest Store--
SELECT 
MIN(Open_Date) AS Oldest_Store
FROM Stores 

--Newest Store
SELECT 
MAX(Open_Date) AS Newest_Store
FROM Stores

--5. Exchange Rate Coverage--

--Earliest Exchange Rate Date--
SELECT 
MIN(Date) AS Earliest_Exchange_Rate_Date
FROM Exchange_Rates

--Latest Exchange Rate Date--
SELECT 
MAX(Date) AS Latest_Exchange_Rate_Date
FROM Exchange_Rates