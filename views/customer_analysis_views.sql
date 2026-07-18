
DROP VIEW IF EXISTS vw_customer_performance;
CREATE VIEW vw_customer_performance AS
SELECT 
`Customer ID`, `Customer Name`,`Segment`,`Country`,`Market`,SUM(`Sales`) total_sales, SUM(`Profit`) total_profits, COUNT(DISTINCT `ORDER ID`) total_orders,SUM(`Quantity`)total_goods_purchased
FROM Global_Superstore gs 
GROUP BY `Customer ID`;

DROP VIEW IF EXISTS vw_customer_segment_performance;
#one row per customer segment
# Purpose: Summarizes business performance by customer segment
CREATE VIEW vw_customer_segment_performance AS
SELECT 
`Segment`,COUNT(DISTINCT `Customer ID`) customers,SUM(`total_sales`) sales,SUM(`total_profits`) profits, COUNT(DISTINCT `Order ID`) total_orders,AVG(order_sales) avg_order_value
FROM(
SELECT
`Segment`,`Customer ID`,SUM(`Sales`) total_sales, SUM(`Profit`) total_profits, `Order ID`, SUM(`Sales`) order_sales
FROM Global_Superstore gs 
GROUP BY gs.`Segment`,gs.`Customer ID`,gs.`Order ID`
) AS order_summary
GROUP BY `Segment`;

DROP VIEW IF EXISTS vw_customer_geography;
#one row per country
#countries perfomance
CREATE VIEW vw_customer_geography AS
SELECT 
`Country`,COUNT(DISTINCT `Customer ID`)customers,COUNT(DISTINCT `Order ID`)orders, SUM(`Sales`) sales, SUM(`Profit`) profits,COUNT(`City`) cities
FROM Global_Superstore gs 
GROUP BY `Country`;



