-- Create a separate working table; leave Sales unchanged.
CREATE TABLE IF NOT EXISTS Norvale_Project AS SELECT * FROM Sales;
-- Check coverage and missing prices.
SELECT COUNT(*) AS TotalRows, MIN(Purchase_Date) AS FirstSale, MAX(Purchase_Date) AS LastSale, COUNT(DISTINCT Region) AS Regions, COUNT(DISTINCT Model_Name) AS Models, SUM(CASE WHEN Purchase_Price IS NULL THEN 1 ELSE 0 END) AS MissingPrices FROM Norvale_Project;
-- Check for leading or trailing spaces.
SELECT Sale_ID, Region FROM Norvale_Project WHERE Region <> TRIM(Region);
-- Clean only the working copy.
UPDATE Norvale_Project SET Region = TRIM(Region) WHERE Region <> TRIM(Region);

-- Q1: Overall performance
SELECT COUNT(*) AS CarsSold, SUM(Purchase_Price) AS TotalRevenue, ROUND(AVG(Purchase_Price),2) AS AvgSalePrice, ROUND(AVG(Discount_Pct)*100,1) AS AvgDiscountPct FROM Norvale_Project;

-- Q2: Revenue by region
SELECT Region, COUNT(*) AS CarsSold, SUM(Purchase_Price) AS TotalRevenue FROM Norvale_Project GROUP BY Region ORDER BY TotalRevenue DESC;

-- Q3: Monthly revenue
SELECT strftime('%Y-%m',Purchase_Date) AS Month, SUM(Purchase_Price) AS TotalRevenue FROM Norvale_Project GROUP BY Month ORDER BY Month;

-- Q4: Top five models
SELECT Model_Name, COUNT(*) AS CarsSold, SUM(Purchase_Price) AS TotalRevenue FROM Norvale_Project GROUP BY Model_Name ORDER BY TotalRevenue DESC LIMIT 5;

-- Q5: Sales by price group
SELECT CASE WHEN Purchase_Price < 25000 THEN 'Budget' WHEN Purchase_Price < 35000 THEN 'Mid-range' ELSE 'Premium' END AS PriceGroup, COUNT(*) AS CarsSold, SUM(Purchase_Price) AS TotalRevenue FROM Norvale_Project GROUP BY PriceGroup ORDER BY TotalRevenue DESC;

-- Q6: Sales by weekday
SELECT CASE strftime('%w',Purchase_Date) WHEN '0' THEN 'Sunday' WHEN '1' THEN 'Monday' WHEN '2' THEN 'Tuesday' WHEN '3' THEN 'Wednesday' WHEN '4' THEN 'Thursday' WHEN '5' THEN 'Friday' WHEN '6' THEN 'Saturday' END AS DayOfWeek, COUNT(*) AS CarsSold, SUM(Purchase_Price) AS TotalRevenue FROM Norvale_Project GROUP BY DayOfWeek ORDER BY TotalRevenue DESC;