USE analytics_lab;

#Which countries generate the highest total sales?
DESCRIBE Global_Superstore;


SELECT 
gs.`Country`,Sum(gs.`Sales`) total_sales
FROM Global_Superstore gs 
GROUP BY `Country`
ORDER BY total_sales  DESC 
LIMIT 5;


#Which countries generate high sales but low profit?
SELECT 
    Country, 
    SUM(Sales) AS Total_Sales, 
    SUM(Profit) AS Total_Profit
FROM Global_Superstore
GROUP BY Country
HAVING SUM(Sales) > 100000  -- Defines "High Sales"
   AND SUM(Profit) < 0      -- Defines "Low/Negative Profit"
ORDER BY Total_Sales DESC;  

#Which cities contribute the highest revenue?
SELECT 
gs.`City`,SUM(gs.`Sales`) total_sales
FROM Global_Superstore gs 
GROUP BY `City`
ORDER BY total_sales DESC 
LIMIT 10;

#Which markets contribute the highest percentage of sales?
SELECT 
    Market, 
    SUM(Sales) AS Market_Total_Sales,
    -- Calculate percentage: (Market Sales / Grand Total Sales) * 100
    ROUND(100.0 * SUM(Sales) / SUM(SUM(Sales)) OVER(), 2) AS Total_Percentage_Distribution
FROM Global_Superstore
GROUP BY Market
ORDER BY Total_Percentage_Distribution DESC;   

#Which product categories generate the most revenue?
SELECT 
	`Category`, SUM(gs.`Sales`) AS category_total_sales,
	-- Calculate percenage: (Category total/Grand total sales) * 100
	ROUND(100.0 * SUM(Sales) / SUM(SUM(Sales)) OVER(),1) AS total_percentage_category_sales
FROM Global_Superstore gs
GROUP BY `Category`
ORDER BY total_percentage_category_sales DESC;

#Which sub-categories generate the most revenue?
SELECT 
	gs.`Sub-Category`, SUM(gs.`Sales`) AS sub_category_total_sales,
	-- Calculate percenage: (Category total/Grand total sales) * 100
	ROUND(100.0 * SUM(Sales) / SUM(SUM(Sales)) OVER(),1) AS total_percentage_sub_category_sales
FROM Global_Superstore gs
GROUP BY `Sub-Category` 
ORDER BY total_percentage_sub_category_sales DESC;










