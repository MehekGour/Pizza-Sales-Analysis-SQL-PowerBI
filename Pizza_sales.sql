CREATE DATABASE Pizza_sales_analysis;
USE Pizza_sales_analysis;
SELECT 
    *
FROM
    pizza_sales;

-- Check total rows
SELECT 
    COUNT(*) AS total_rows
FROM
    pizza_sales;

-- Total Number of Orders
SELECT 
    COUNT(DISTINCT order_id) AS Total_orders
FROM
    pizza_sales;

-- Total pizzas sold
SELECT 
    SUM(quantity) AS Total_Pizzas_sold
FROM
    pizza_sales;

-- Check Total Revenue
SELECT 
    SUM(total_price) AS Total_Revenue
FROM
    pizza_sales;

-- Calculate average order value
SELECT 
    SUM(total_price) / COUNT(DISTINCT order_id) AS Avg_Order_Value
FROM
    pizza_sales;
    
-- Avg pizzas per order 
SELECT 
    CAST(CAST(SUM(quantity) AS DECIMAL (10 , 2 )) / CAST(COUNT(DISTINCT order_id) AS DECIMAL (10 , 2 ))
        AS DECIMAL (10 , 2 )) AS Avg_Pizzas_per_order
FROM
    pizza_sales;
    
-- Daily Trend for Total Orders
SELECT 
    order_date
FROM
    pizza_sales
LIMIT 10;

SHOW COLUMNS FROM pizza_sales LIKE 'order_date';

SELECT 
    DAYNAME(STR_TO_DATE(order_date, '%d-%m-%Y')) AS order_day,
    COUNT(DISTINCT order_id) AS total_orders
FROM
    pizza_sales
GROUP BY DAYOFWEEK(STR_TO_DATE(order_date, '%d-%m-%Y')) , DAYNAME(STR_TO_DATE(order_date, '%d-%m-%Y'))
ORDER BY DAYOFWEEK(STR_TO_DATE(order_date, '%d-%m-%Y'));

-- Monthly Trend for Total Orders
SELECT 
    MONTHNAME(STR_TO_DATE(order_date, '%d-%m-%Y')) AS Month_Name,
    COUNT(DISTINCT order_id) AS Total_Orders
FROM
    pizza_sales
GROUP BY MONTH(STR_TO_DATE(order_date, '%d-%m-%Y')) , MONTHNAME(STR_TO_DATE(order_date, '%d-%m-%Y'))
ORDER BY MONTH(STR_TO_DATE(order_date, '%d-%m-%Y'));

-- % of Sales by Pizza Category
SELECT
    pizza_category,
    CAST(
        SUM(total_price) * 100 /
        (SELECT SUM(total_price) FROM pizza_sales)
        AS DECIMAL(10,2)
    ) AS Percentage_of_Sales
FROM pizza_sales
GROUP BY pizza_category
ORDER BY Percentage_of_Sales DESC;

-- % of Sales by Pizza Size
SELECT 
    pizza_size,
    CAST(SUM(total_price) * 100 / (SELECT 
                SUM(total_price)
            FROM
                pizza_sales)
        AS DECIMAL (10 , 2 )) AS Percentage_of_Sales
FROM
    pizza_sales
GROUP BY pizza_size
ORDER BY Percentage_of_Sales DESC;

-- Total Pizzas Sold by Pizza Category
SELECT
    pizza_category,
    SUM(quantity) AS Total_Pizzas_Sold
FROM pizza_sales
GROUP BY pizza_category
ORDER BY Total_Pizzas_Sold DESC;

-- Top 5 Pizzas by Revenue
SELECT
    pizza_name,
    SUM(total_price) AS Total_Revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue DESC
LIMIT 5;

-- Bottom 5 Pizzas by Revenue
SELECT
    pizza_name,
    SUM(total_price) AS Total_Revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue ASC
LIMIT 5;

-- Top 5 Pizzas by Quantity
SELECT
    pizza_name,
    SUM(quantity) AS Total_Quantity
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Quantity DESC
LIMIT 5;

-- Bottom 5 Pizzas by Quantity
SELECT
    pizza_name,
    SUM(quantity) AS Total_Quantity
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Quantity ASC
LIMIT 5;

-- Top 5 Pizzas by Total Orders
SELECT
    pizza_name,
    COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders DESC
LIMIT 5;

-- Bottom 5 Pizzas by Total Orders
SELECT
    pizza_name,
    COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders ASC
LIMIT 5;