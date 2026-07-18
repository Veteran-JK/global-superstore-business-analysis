DROP VIEW IF  EXISTS vw_country_performance;

CREATE VIEW vw_country_performance AS
SELECT `Country`, SUM(`Sales`) total_countries_sales, SUM(`Profit`) total_countries_profits, COUNT(DISTINCT `Customer ID`)total_countries_customers,COUNT(DISTINCT `ORDER ID`) total_countries_orders,COUNT(DISTINCT `City`) total_cities
FROM Global_Superstore
GROUP BY Country;

DROP VIEW IF EXISTS vw_market_performance;

CREATE  VIEW vw_market_performance AS
SELECT `Market`, SUM(`Sales`) total_market_sales, SUM(`Profit`) total_market_profits, COUNT(DISTINCT `Customer ID`) total_market_customers,COUNT(DISTINCT `ORDER ID`) total_market_orders, COUNT(DISTINCT `Country`) total_countries
FROM Global_Superstore
GROUP BY Market;


DROP VIEW IF EXISTS vw_city_performance;
CREATE VIEW vw_city_performance AS
SELECT `City`, SUM(`Sales`) total_city_sales, SUM(`Profit`) total_city_profits, COUNT(DISTINCT `Customer ID`) total_city_customers,COUNT(DISTINCT `ORDER ID`) total_city_orders, COUNT(DISTINCT `Region`) total_regions
FROM Global_Superstore
GROUP BY City;

DROP VIEW IF EXISTS vw_category_performance;
CREATE  VIEW vw_category_performance AS
SELECT `Category`, SUM(`Sales`) total_category_sales, SUM(`Profit`) total_category_profits, COUNT(DISTINCT `Customer ID`) total_category_customers,COUNT(DISTINCT `ORDER ID`) total_category_orders
FROM Global_Superstore
GROUP BY Category;

DROP VIEW IF EXISTS vw_subcategory_performance;
CREATE VIEW vw_subcategory_performance AS
SELECT `Sub-Category`, SUM(`Sales`) total_sub_category_sales, SUM(`Profit`) total_sub_category_profits, COUNT(DISTINCT `Customer ID`) total_sub_category_customers,COUNT(DISTINCT `ORDER ID`) total_sub_category_orders
FROM Global_Superstore
GROUP BY `Sub-Category`;