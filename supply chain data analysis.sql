CREATE DATABASE supply_chain;
USE supplychaindb;

SELECT * 
FROM supply_chain_data
LIMIT 10;

DESCRIBE supply_chain_data;

#Data Cleaning
SELECT *
FROM supply_chain_data
WHERE `Revenue generated` IS NULL;

SELECT SKU,
COUNT(*) AS duplicate_count
FROM supply_chain_data
GROUP BY SKU
HAVING COUNT(*) > 1;

#SQL Analysis
#Total_Revenue
SELECT SUM(`Revenue generated`) AS Total_Revenue
FROM supply_chain_data;

#Revenue by Product Type
SELECT `Product type`,
ROUND(SUM(`Revenue generated`),2) AS Revenue
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Revenue DESC;

#Top 10 Products by Revenue
SELECT SKU,
ROUND(SUM(`Revenue generated`),2) AS Revenue
FROM supply_chain_data
GROUP BY SKU
ORDER BY Revenue DESC
LIMIT 10;

#Revenue by Supplier
SELECT `Supplier name`,
ROUND(SUM(`Revenue generated`),2) AS Revenue
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Revenue DESC;

#Average Stock Level
SELECT ROUND(AVG(`Stock levels`),2) AS Avg_Stock
FROM supply_chain_data;

#Inspection Results Count
SELECT `Inspection results`,
COUNT(*) AS Total
FROM supply_chain_data
GROUP BY `Inspection results`;

#Transportation Mode Analysis
SELECT `Transportation modes`,
COUNT(*) AS Orders
FROM supply_chain_data
GROUP BY `Transportation modes`;

#Manufacturing Cost by Product Type
SELECT `Product type`,
ROUND(AVG(`Manufacturing costs`),2) AS Avg_Cost
FROM supply_chain_data
GROUP BY `Product type`;