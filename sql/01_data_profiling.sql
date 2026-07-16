USE analytics_lab;

SHOW TABLES;

DESCRIBE Global_Superstore;


SELECT * FROM supermarket s ;
SELECT * FROM Global_Superstore gs;


SELECT COUNT(*)
FROM Global_Superstore;
#DATA VALIDATION CHECK
SELECT
COUNT(*) AS MissingIDs
FROM Global_Superstore
WHERE `Customer ID` or `Order ID` or `Product ID`   IS NULL;

SELECT
COUNT(*) AS MissingValues
FROM Global_Superstore
WHERE `Sales` IS NULL;

SELECT DISTINCT Discount
FROM Global_Superstore
ORDER BY Discount;

SELECT
COUNT(*) AS Missingvalues
FROM Global_Superstore
WHERE `Profit` IS NULL;
#EDA
SELECT 'TOTAL SALES' AS measure_name, SUM(Sales) AS measure_value FROM Global_Superstore gs
UNION ALL
SELECT 'TOTAL PROFITS' AS measure_name, SUM(Profit) AS measure_value FROM Global_Superstore gs 
UNION ALL
SELECT 'TOTAL NR OF CUSTOMERS' AS measure_name,Count(DISTINCT gs.`Customer ID` ) AS measure_value FROM Global_Superstore gs 
UNION ALL 
SELECT 'TOTAL NR OF ORDERS' AS measure_name, Count(DISTINCT gs.`Order ID`) AS measure_value FROM  Global_Superstore gs 
UNION ALL
SELECT 'TOTAL NR PRODUCTS' AS meaasure_name, COUNT(DISTINCT gs.`Product ID`) AS measure_value FROM Global_Superstore gs 
UNION ALL
SELECT 'TOTAL ITEMS SOLD' AS measure_name, SUM(gs.`Quantity`)AS measure_value FROM Global_Superstore gs
UNION ALL
SELECT 'TOTAL NR OF COUNTRIES' AS measure_name, COUNT(DISTINCT gs.`Country`) AS measure_value FROM Global_Superstore gs 
UNION ALL
SELECT 'TOTAL NR OF CATEGORIES' AS measure_name, COUNT(DISTINCT gs.`Category`) AS measure_value FROM Global_Superstore gs
UNION ALL
SELECT 'TOTAL NR OF SUB-CATEGORIES' AS measure_name, COUNT(DISTINCT gs.`Sub-Category`) AS measure_value FROM Global_Superstore gs
UNION ALL 
SELECT 'TOTAL NR OF SEGMENTS' AS measure_name, COUNT(DISTINCT gs.`Segment`) AS measure_value FROM Global_Superstore gs
UNION ALL
SELECT 'TOTAL NR OF SHIP MODES' AS measure_name, COUNT(DISTINCT gs.`Ship Mode`) AS measure_value FROM Global_Superstore gs
UNION ALL 
SELECT 'TOTAL NR OF MARKETS' AS measure_name, COUNT(DISTINCT gs.`Market`) AS measure_value FROM Global_Superstore gs 
UNION ALL
SELECT 'TOTAL NR OF REGIONS' AS measure_name, COUNT(DISTINCT gs.`Region`) AS measure_value FROM Global_Superstore gs 
UNION ALL
SELECT 'TOTAL NR OF STATE' AS measure_name, COUNT(DISTINCT gs.`State`) AS measure_value FROM Global_Superstore gs 
UNION ALL 
SELECT 'TOTAL NR OF CITIES' AS measure_name, COUNT(DISTINCT gs.`City`) AS measure_value FROM Global_Superstore gs 
UNION ALL
SELECT 'FIRST ORDER DATE' AS measure_name, MIN(gs.`Year`) AS measure_value FROM Global_Superstore gs 
UNION ALL
SELECT 'LAST ORDER DATE' AS measure_name, MAX(gs.`Year`) AS measure_value FROM Global_Superstore gs 
;

#SHIP MODES AND THEIR FREQUENCY OF USE
SELECT
gs.`Ship Mode`,COUNT(gs.`Order ID`) total_orders_per_shipmode
FROM Global_Superstore gs 
GROUP BY `Ship Mode` 
ORDER BY total_orders_per_shipmode DESC;

#SHIP MODES AND THEIR PROFIT RETURNS
SELECT
gs.`Ship Mode`, SUM(Profit) Profit_return_per_shipmode
FROM Global_Superstore gs 
GROUP BY `Ship Mode` 
ORDER BY Profit_return_per_shipmode  DESC;

#The sales director wants to know whether every product category contributes equally to the business.
SELECT 
gs.`Category`, SUM(Sales) sales_distribution
FROM Global_Superstore gs 
GROUP BY Category 
ORDER BY sales_distribution DESC;

#How are orders distributed across product categories?
SELECT 
gs.`Category`, COUNT(gs.`Order ID` ) orders_distribution
FROM Global_Superstore gs 
GROUP BY Category 
ORDER BY orders_distribution  DESC;

#Which customer segments exist, and what percentage of total orders belongs to each segment?
SELECT 
    gs.`Segment`, 
    COUNT(DISTINCT gs.`Order ID`) AS total_orders,
    -- Calculate percentage: (Segment Orders / Total Orders) * 100
    (COUNT(DISTINCT gs.`Order ID`) * 100.0 / SUM(COUNT(DISTINCT gs.`Order ID`)) OVER ()) AS percentage_of_total_orders
FROM Global_Superstore gs 
GROUP BY gs.`Segment` 
ORDER BY percentage_of_total_orders DESC;   

#Which important business columns contain missing or NULL values?
SELECT 
COUNT(*) AS MissingChecks
FROM Global_Superstore
WHERE `Customer ID` OR `Order ID`  IS NULL
UNION ALL
SELECT 
COUNT(*) AS MissingCustomerIDs
FROM Global_Superstore
WHERE `Product ID` OR `Quantity`  IS NULL;

#How many unique products exist within each category and sub-category?
SELECT 
gs.`Category`,gs.`Sub-Category`, COUNT(DISTINCT gs.`Product ID`) unique_product
FROM Global_Superstore gs 
GROUP BY Category,`Sub-Category`;

#What are the minimum, maximum, and average values for:
#Sales
#Profit
#discount
#Quantity
SELECT 'MINMUM SALES' As measure_name, MIN(gs.`Sales`) AS measure_value FROM Global_Superstore gs
UNION ALL 
SELECT 'MAX SALES' As measure_name, MAX(gs.`Sales`) AS measure_value FROM Global_Superstore gs
UNION ALL
SELECT 'AVERAGE SALES' As measure_name,AVG(gs.`Sales`) AS measure_value FROM Global_Superstore gs
UNION ALL
SELECT 'MINMUM PROFITS' As measure_name, MIN(gs.`Profit`) AS measure_value FROM Global_Superstore gs
UNION ALL 
SELECT 'MAXMUM PROFITS' As measure_name, MAX(gs.`Profit`) AS measure_value FROM Global_Superstore gs
UNION ALL
SELECT 'AVERAGE PROFITS' As measure_name, AVG(gs.`Profit`) AS measure_value FROM Global_Superstore gs
UNION ALL
SELECT 'MINMUM QUANTITY ORDER' As measure_name, MIN(gs.`Quantity`) AS measure_value FROM Global_Superstore gs
UNION ALL
SELECT 'MAXMUM QUANTITY ORDER' As measure_name, MAX(gs.`Quantity`) AS measure_value FROM Global_Superstore gs
UNION ALL
SELECT 'AVERAGE QUANTITY ORDER' As measure_name, AVG(gs.`Quantity`) AS measure_value FROM Global_Superstore gs
UNION ALL
SELECT 'MIN DISCOUNT' AS measure_name, MIN(gs.`Discount`) AS  measure_value FROM Global_Superstore gs
UNION ALL
SELECT 'MAX DISCOUNT' AS measure_name, MAX(gs.`Discount`) AS  measure_value FROM Global_Superstore gs;



