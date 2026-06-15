create  database sales;
use sales;
-- TOTAL REVENUE
SELECT 
    ROUND(SUM(Total_Amount), 2)
FROM
    sales_data;


-- TOTAL 5 PRODUCT 
SELECT 
    Product, COUNT(*) AS total_order
FROM
    sales_data
GROUP BY Product
ORDER BY total_order DESC
LIMIT 5;
 
 
 
 -- TOP 5 CITIES 
SELECT 
    City, COUNT(*) AS top_city
FROM
    sales_data
GROUP BY City
ORDER BY top_city DESC
LIMIT 5;
 
 -- HIGHEST CATEGORY REVENUE 
SELECT 
    Category,
    ROUND(SUM(Total_Amount), 2) AS total_category_revenue
FROM
    sales_data
GROUP BY Category
ORDER BY total_category_revenue DESC
LIMIT 5;
 
 -- LOWEST CATEGORY REVENUE
SELECT 
    Category,
    ROUND(SUM(Total_Amount), 2) AS total_category_revenue
FROM
    sales_data
GROUP BY Category
ORDER BY total_category_revenue ASC
LIMIT 5;
 
 -- MONTHLY SALES TRENDS
SELECT 
    DATE_FORMAT(Date, '%y %m') AS monthly_sale,
    ROUND(SUM(Total_Amount), 2) AS total_sales
FROM
    sales_data
GROUP BY DATE_FORMAT(Date, '%y %m')
ORDER BY monthly_sale;
 
 
 -- QUATERLY SALES TRENDS 
SELECT 
    CONCAT(QUARTER(Date)) AS quaterly_sale,
    ROUND(SUM(Total_Amount), 2) AS total_sales
FROM
    sales_data
GROUP BY CONCAT(QUARTER(Date))
ORDER BY quaterly_sale;
 
-- RUNING TOTAL SALE  
SELECT 
    Date, SUM(Total_Amount) AS daily_sale
FROM
    sales_data
GROUP BY Date
ORDER BY Date;
 
--  REVENUE CONTRIBUSTION BY CATEGORY 
SELECT 
    Category,
    ROUND(SUM(Total_Amount), 2) AS total_sale,
    (SUM(Total_Amount) * 100) / (SELECT 
            ROUND(SUM(Total_Amount), 2)
        FROM
            sales_data) AS contribution_percentage
FROM
    sales_data
GROUP BY Category
ORDER BY contribution_percentage DESC;