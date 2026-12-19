USE automobile_sales;

SELECT COUNT(*) AS Total_Records
FROM CarSales;
USE automobile_sales;

SELECT
    COUNT(*) AS Total_Cars,
    SUM(sellingprice) AS Total_Revenue,
    ROUND(AVG(sellingprice), 2) AS Average_Selling_Price,
    COUNT(DISTINCT make) AS Total_Brands
FROM CarSales;
SELECT
    make AS Brand,
    COUNT(*) AS Cars_Sold,
    ROUND(SUM(sellingprice), 2) AS Total_Revenue,
    ROUND(AVG(sellingprice), 2) AS Average_Price
FROM CarSales
GROUP BY make
ORDER BY Total_Revenue DESC;
SELECT
    DATE_FORMAT(saledate, '%Y-%m') AS Sales_Month,
    COUNT(*) AS Cars_Sold,
    SUM(sellingprice) AS Monthly_Revenue,
    ROUND(AVG(sellingprice), 2) AS Average_Price
FROM CarSales
GROUP BY DATE_FORMAT(saledate, '%Y-%m')
ORDER BY Sales_Month;
SELECT
    state AS State,
    COUNT(*) AS Cars_Sold,
    SUM(sellingprice) AS Total_Revenue,
    ROUND(AVG(sellingprice), 2) AS Average_Price
FROM CarSales
GROUP BY state
ORDER BY Total_Revenue DESC;
SELECT
    transmission AS Transmission_Type,
    COUNT(*) AS Cars_Sold,
    SUM(sellingprice) AS Total_Revenue,
    ROUND(AVG(sellingprice), 2) AS Average_Price
FROM CarSales
GROUP BY transmission
ORDER BY Total_Revenue DESC;
SELECT
    body AS Body_Type,
    COUNT(*) AS Cars_Sold,
    SUM(sellingprice) AS Total_Revenue,
    ROUND(AVG(sellingprice), 2) AS Average_Price
FROM CarSales
GROUP BY body
ORDER BY Cars_Sold DESC;
SELECT
    `condition` AS Vehicle_Condition,
    COUNT(*) AS Cars_Sold,
    ROUND(AVG(sellingprice), 2) AS Average_Selling_Price,
    ROUND(AVG(mmr), 2) AS Average_MMR,
    SUM(sellingprice) AS Total_Revenue
FROM CarSales
GROUP BY `condition`
ORDER BY Vehicle_Condition DESC;
-- QUERY 8: TOP 10 MOST EXPENSIVE CARS

SELECT
    sale_id,
    make,
    model,
    `year`,
    body,
    sellingprice,
    mmr,
    state
FROM CarSales
ORDER BY sellingprice DESC
LIMIT 10;
-- QUERY 9: SELLING PRICE VS MMR ANALYSIS

SELECT
    make AS Brand,
    COUNT(*) AS Cars_Sold,
    ROUND(AVG(sellingprice), 2) AS Average_Selling_Price,
    ROUND(AVG(mmr), 2) AS Average_MMR,
    ROUND(AVG(sellingprice - mmr), 2) AS Average_Price_Difference,
    SUM(sellingprice - mmr) AS Total_Price_Difference
FROM CarSales
GROUP BY make
ORDER BY Average_Price_Difference DESC;
-- QUERY 10: VEHICLE AGE ANALYSIS

SELECT
    vehicle_age AS Vehicle_Age,
    COUNT(*) AS Cars_Sold,
    ROUND(AVG(sellingprice), 2) AS Average_Selling_Price,
    SUM(sellingprice) AS Total_Revenue
FROM CarSales
GROUP BY vehicle_age
ORDER BY vehicle_age;
-- QUERY 11: TOP 5 BEST-SELLING CAR MODELS

SELECT
    make AS Brand,
    model AS Model,
    COUNT(*) AS Cars_Sold,
    ROUND(AVG(sellingprice), 2) AS Average_Selling_Price,
    SUM(sellingprice) AS Total_Revenue
FROM CarSales
GROUP BY make, model
ORDER BY Cars_Sold DESC
LIMIT 5;
-- QUERY 12: BRAND-WISE PRICE PERFORMANCE

SELECT
    make AS Brand,
    COUNT(*) AS Cars_Sold,
    SUM(sellingprice) AS Total_Revenue,
    SUM(mmr) AS Total_MMR,
    SUM(price_difference) AS Total_Price_Difference,
    ROUND(
        SUM(price_difference) * 100.0 / NULLIF(SUM(mmr), 0),
        2
    ) AS Price_Difference_Percentage
FROM CarSales
GROUP BY make
ORDER BY Total_Price_Difference DESC;