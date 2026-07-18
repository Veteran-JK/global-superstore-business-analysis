USE analytical_lab;

#our top 20 high spenders; by sales
SELECT 
`Customer ID`,`Customer Name`,`Country`, SUM(`Sales`) total_customer_sales
FROM  Global_Superstore gs 
Group BY  `Customer ID`
ORDER BY total_customer_sales DESC
LIMIT 20;

#OUR TOP 20 TIER CUSTOMER GENERATING HIGHEST PROFITS
#Note; top spenders may not be necessarily generating big profits
SELECT 
`Customer ID`,`Customer Name` ,`Country`, SUM(`Profit`) total_profit_g_customer
FROM  Global_Superstore gs 
GROUP  BY `Customer ID` 
ORDER BY total_profit_g_customer DESC 
LIMIT 20;

#OUR TOP 20 MOST ACTIVE CUSTOMER BY ORDER FREQUENCY
SELECT 
`Customer ID`,`Customer Name` ,`Country`,COUNT(DISTINCT `Order ID`) total_orders_placed
FROM Global_Superstore gs 
GROUP BY `Customer ID` 
ORDER BY total_orders_placed DESC;

#CUSTOMERS WITH HIGHEST AVERAGE ORDER VALUE.
#ORDER VALUE=TOTAL SALES IN 1 COMPLETE ORDER(SUM OF SALES PLACED UNDER ONE ORDER ID) 
#This helps distinguish:
#frequent small buyers and occasional high-value buyers
#is average order value different to average sales per customer?
#average order value is more significant to the business than the average customer purchase.
SELECT 
    `Customer ID`, 
    `Customer Name`, 
    `Country`, 
    AVG(Order_Total) AS Avg_Order_Value
FROM (
    SELECT 
        `Customer ID`, 
        `Customer Name`, 
        `Country`, 
        `Order ID`, 
        SUM(`Sales`) AS Order_Total
    FROM Global_Superstore
    GROUP BY `Customer ID`, `Customer Name`, `Country`, `Order ID`
) AS Order_Summary
GROUP BY `Customer ID`, `Customer Name`, `Country`
ORDER BY Avg_Order_Value DESC
LIMIT 20;  

#segment generating highest sales
SELECT 
`Segment`,SUM(`Sales`) as total_segment_sales
FROM Global_Superstore gs 
GROUP BY gs.Segment
ORDER BY total_segment_sales DESC;

#segment generating highest profits. 

SELECT 
`Segment`,SUM(`Profit`) as total_segment_profit
FROM Global_Superstore gs 
GROUP BY gs.Segment
ORDER BY total_segment_profit DESC;
#are the segments perfoming consistently across all markets.
SELECT 
`Market`,`Segment`,SUM(`Profit`) as total_segment_profit
FROM Global_Superstore gs 
GROUP BY gs.Market ,gs.Segment;

# which customer segment has the highest average order value
#avg order value(order value = sum(sales) under one order id)
SELECT  
`Segment`,AVG(order_total) AS  avg_order_value
FROM (
SELECT
`Segment`, SUM(`Sales`) as order_total
FROM Global_Superstore gs 
GROUP BY gs.Segment 
) AS segment_summary
GROUP BY Segment 
ORDER BY avg_order_value  DESC;

#countries with the largest customer base
SELECT 
`Country`, COUNT(DISTINCT `Customer ID`) customers
FROM Global_Superstore gs 
GROUP BY Country 
ORDER BY customers DESC;

#cities with the highest number of unique customers
SELECT 
`City`,COUNT(DISTINCT `Customer ID`) customers
FROM Global_Superstore gs 
GROUP BY City 
ORDER BY customers DESC;

#CUSTOMERS WITH HIGH SALES BUT GENERATING LOW PROFITS
#SCENARIO:CUSTOMERS THAT DO BULK PURCHASES WHEN THEY'VE DISCOUNT MOSTLY
#WE HAVE TO DEFINE WHAT IS VALUED AS HIGH PURCHASE AND ALSO LOW PROFITS.
#COMPLICATED BUT WE CAN ALSO DO SALES/PROFITS RATIO. FOR THE 'HIGH PURCHASES'
#FOR NOW WILL ASSUME:
#HIGH SALE=>10000
#LOW-PROFIT<1000
SELECT 
`Customer ID`,`Customer Name`,`Country`,SUM(`Sales`) total_sales, SUM(`Profit`) total_profits
FROM Global_Superstore gs 
GROUP BY `Customer ID`  HAVING total_sales >10000 AND total_profits <1000
ORDER BY total_sales DESC ;

#customers generating losses to the company
#might need investigation
SELECT 
`Customer ID`,`Customer Name`, `Country`, SUM(`Profit`) loss_generated
FROM Global_Superstore gs 
GROUP BY `Customer ID` HAVING  loss_generated < 0
ORDER BY loss_generated ;

#CUSTOMER LOYALT
#IN THIS DATASET WE DON'T HAVE ORDER DATES  OR customer registration dates FOR THE DATASET.
#WILL JUST USE ORDER ID TO GET CUSTOMER WITH THE HIGHEST NUMBER OF ORDERS
SELECT 
`Customer ID`, `Customer Name`, COUNT(DISTINCT `Order ID`) orders_placed
FROM Global_Superstore gs 
GROUP BY `Customer ID` 
ORDER BY `orders_placed` DESC;

#How many orders does the average customer place
SELECT 
AVG(total_orders) average_customer_orders
FROM (
SELECT
`Customer ID`,COUNT(DISTINCT `Order ID`) total_orders
 FROM Global_Superstore gs
 GROUP BY `Customer ID`
) AS orders_place_summary









