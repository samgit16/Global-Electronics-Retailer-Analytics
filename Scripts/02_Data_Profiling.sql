--Date Profiling--
/* ============================================================
   🧪 Data Profiling Summary
   ------------------------------------------------------------
   Purpose: To assess dataset quality through row counts, nulls,
   and duplicate checks.

   ✅ Row Counts → Verified record volumes across all tables.
   ✅ Nulls → Found missing values only in Delivery_Date.
   ✅ Duplicates → No duplicate keys detected in Customers,
      Products, or Stores.

   Business Value:
   - Confirms overall dataset integrity and uniqueness.
   - Missing Delivery_Date values likely reflect cancelled orders,
     pending shipments, or incomplete records.
   - Ensures clean foundation for reliable KPI analysis.
   ============================================================ */

--Row Counts--
SELECT COUNT(*) FROM Customers;
SELECT COUNT(*) FROM Products;
SELECT COUNT(*) FROM Sales;
SELECT COUNT(*) FROM Stores;
SELECT COUNT(*) FROM Exchange_Rates;
-----------------------------------------

--Null Analysis--

SELECT 
    COUNT(*) - COUNT(Delivery_Date) AS null_Delivery_Date
FROM Sales;


--Duplicate Analysis-- /* Checking if customerkey,productkey,storekey is unique */

SELECT CustomerKey,
COUNT(*)
FROM Customers
GROUP BY CustomerKey
HAVING COUNT(*) > 1;


SELECT ProductKey,
COUNT(*)
FROM Products
GROUP BY ProductKey
HAVING COUNT(*) > 1;

SELECT Storekey,
COUNT(*)
FROM Stores
GROUP BY Storekey
HAVING COUNT(*) > 1;
