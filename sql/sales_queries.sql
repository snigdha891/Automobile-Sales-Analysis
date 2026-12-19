-- Automobile Sales Analysis | SQL Server-compatible queries
-- Import outputs/car_sales_clean.csv into a table named dbo.CarSales.
-- Suggested data types: sale_id varchar(20), year int, make varchar(50),
-- model varchar(80), sellingprice decimal(12,2), mmr decimal(12,2),
-- saledate date, state varchar(10), body varchar(30).

-- 1. Overall KPIs
SELECT COUNT(*) AS total_sales,
       SUM(sellingprice) AS total_revenue,
       AVG(sellingprice) AS average_selling_price,
       COUNT(DISTINCT make) AS brands_sold
FROM dbo.CarSales;

-- 2. Revenue and volume by brand
SELECT make, COUNT(*) AS cars_sold, SUM(sellingprice) AS revenue,
       AVG(sellingprice) AS avg_selling_price
FROM dbo.CarSales
GROUP BY make
ORDER BY revenue DESC;

-- 3. Monthly revenue
SELECT YEAR(saledate) AS sale_year, MONTH(saledate) AS sale_month,
       SUM(sellingprice) AS monthly_revenue
FROM dbo.CarSales
GROUP BY YEAR(saledate), MONTH(saledate)
ORDER BY sale_year, sale_month;

-- 4. Top 10 models by revenue
SELECT TOP (10) make, model, SUM(sellingprice) AS revenue,
       COUNT(*) AS units_sold
FROM dbo.CarSales
GROUP BY make, model
ORDER BY revenue DESC;

-- 5. Sales by state
SELECT state, COUNT(*) AS units_sold, SUM(sellingprice) AS revenue
FROM dbo.CarSales
GROUP BY state
ORDER BY revenue DESC;

-- 6. Average selling price by body type
SELECT body, AVG(sellingprice) AS average_price, COUNT(*) AS units_sold
FROM dbo.CarSales
GROUP BY body
ORDER BY average_price DESC;

-- 7. Selling price compared with market estimate
SELECT make,
       AVG(sellingprice - mmr) AS avg_price_difference,
       AVG((sellingprice - mmr) * 100.0 / NULLIF(mmr,0)) AS avg_difference_pct
FROM dbo.CarSales
GROUP BY make
ORDER BY avg_price_difference DESC;

-- 8. Vehicle age analysis
SELECT (YEAR(saledate) - year) AS vehicle_age,
       COUNT(*) AS units_sold, AVG(sellingprice) AS average_price
FROM dbo.CarSales
GROUP BY (YEAR(saledate) - year)
ORDER BY vehicle_age;

-- 9. Transmission mix
SELECT transmission, COUNT(*) AS units_sold,
       SUM(sellingprice) AS revenue
FROM dbo.CarSales
GROUP BY transmission
ORDER BY units_sold DESC;

-- 10. High-value sales (above overall average)
SELECT *
FROM dbo.CarSales
WHERE sellingprice > (SELECT AVG(sellingprice) FROM dbo.CarSales)
ORDER BY sellingprice DESC;

-- 11. Monthly sales count
SELECT YEAR(saledate) AS sale_year, MONTH(saledate) AS sale_month,
       COUNT(*) AS units_sold
FROM dbo.CarSales
GROUP BY YEAR(saledate), MONTH(saledate)
ORDER BY sale_year, sale_month;

-- 12. Data quality checks
SELECT COUNT(*) AS rows_with_invalid_price
FROM dbo.CarSales
WHERE sellingprice <= 0 OR mmr <= 0;

SELECT sale_id, COUNT(*) AS duplicate_count
FROM dbo.CarSales
GROUP BY sale_id
HAVING COUNT(*) > 1;
