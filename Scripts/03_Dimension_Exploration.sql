--Dimension Exploration--
/* ============================================================
   🌍 Dimension Exploration Summary
   ------------------------------------------------------------
   Purpose: To map dataset breadth by exploring customer, product,
   and store attributes.

   ✅ Customers → Gender, Country, State, City, Continent
   ✅ Products → Category, Subcategory, Brand
   ✅ Stores → Country

   Business Value:
   - Reveals diversity across demographics, products, and markets.
   - Builds foundation for slicing KPIs by multiple perspectives.
   ============================================================ */

--Customers--
--Genders--

SELECT DISTINCT Gender
FROM Customers

--Countries--

SELECT DISTINCT Country
FROM Customers

--State--

SELECT DISTINCT State
FROM Customers

--City-

SELECT DISTINCT City
FROM Customers

--Continents--

SELECT DISTINCT Continent 
FROM Customers

--Products--

SELECT DISTINCT Category 
FROM Products

SELECT DISTINCT Subcategory 
FROM Products

SELECT DISTINCT Brand
FROM Products

--Stores--
SELECT DISTINCT Country FROM Stores

