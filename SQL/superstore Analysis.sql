CREATE DATABASE ecommerce_sales;
USE ecommerce_sales;


# Q1. Total Sales
CREATE VIEW total_sales AS
SELECT ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore_clean;


# Q2. Total Profit
CREATE VIEW total_profit AS
SELECT ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore_clean;

# Q3. Total Orders
CREATE VIEW total_orders AS
SELECT COUNT(DISTINCT `Order_ID`) AS Total_Orders
FROM superstore_clean;


# Q4. Total Customers
CREATE VIEW total_customers AS
SELECT COUNT(DISTINCT `Customer_ID`) AS Total_Customers
FROM superstore_clean;


# Q5. Sales by Category
CREATE VIEW sales_by_category AS
SELECT
Category,
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore_clean
GROUP BY Category;

# Q6. Profit by Category
CREATE VIEW profit_by_category AS
SELECT
Category,
ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore_clean
GROUP BY Category;

# Q7. Top 10 Products by Sales
CREATE VIEW top10_products_sales AS
SELECT
`Product_Name`,
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore_clean
GROUP BY `product_name`
ORDER BY Total_Sales DESC
LIMIT 10;

# Q8. Top 10 Customers by Sales
CREATE VIEW top10_customers_sales AS
SELECT
`Customer_Name`,
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore_clean
GROUP BY `Customer_Name`
ORDER BY Total_Sales DESC
LIMIT 10;


# Q9. Sales by Region
CREATE VIEW sales_by_region AS
SELECT
Region,
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore_clean
GROUP BY Region;

# Q10. Profit by State
CREATE VIEW profit_by_state AS
SELECT
State,
ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore_clean
GROUP BY State;

# Q11. Sales by Ship Mode
CREATE VIEW sales_by_shipmode AS
SELECT
`Ship_Mode`,
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore_clean
GROUP BY `Ship_Mode`;


# Q12. Average Discount by Category
CREATE VIEW avg_discount_category AS
SELECT
Category,
ROUND(AVG(Discount),2) AS Avg_Discount
FROM superstore_clean
GROUP BY Category;

# Q13. Monthly Sales Trend
CREATE VIEW monthly_sales AS
SELECT
YEAR(`Order_Date`) AS Year,
MONTH(`Order_Date`) AS Month,
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore_clean
GROUP BY YEAR(`Order_Date`), MONTH(`Order_Date`);


# Q15. Top 10 Most Profitable Products
CREATE VIEW top10_profitable_products AS
SELECT
`Product_Name`,
ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore_clean
GROUP BY `Product_Name`
ORDER BY Total_Profit DESC
LIMIT 10;