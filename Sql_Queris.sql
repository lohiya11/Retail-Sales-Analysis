create database Retail_Shop;
use Retail_Shop;
CREATE TABLE sales_data (
    order_id INT,
    date DATE,
    sku VARCHAR(10),
    product_name VARCHAR(50),
    quantity INT,
    selling_price FLOAT,
    total_amount FLOAT
);
CREATE TABLE product_data (
    sku VARCHAR(10),
    product_name VARCHAR(50),
    category VARCHAR(50),
    cost_price FLOAT
);
CREATE TABLE inventory_data (
    sku VARCHAR(10),
    opening_stock INT,
    purchased_qty INT,
    sold_qty INT
);
select * from sales_data;
select * from product_data;
select * from inventory_data;

-- Total Data Count krne ke liyeee ------ 
Select count(*) from sales_data;

-- Ye dekhne ke liye ki 2 years ka data aaya ki nhi ----
select min(date) , max(date) from sales_data;

-- Total Amount Check krne ke liyeee--- 
select sum(Total_Amount) as Total_sales from sales_data;
-- 2023 ka Total Amount Check krne ke liyeee--- 
select sum(Total_Amount) as Total_sales from sales_data where year =2023;

-- Total Oder count krne ke liye -----
select count(Order_ID) as Total_orders from sales_data;

-- Total Qty count krne ke liye -----
select sum(Quantity) As Total_Qty from sales_data;

SELECT 
    DATE_FORMAT(date, '%Y-%m') AS month,
    SUM(total_amount) AS sales
FROM sales_data
GROUP BY month
ORDER BY month;

-- Profit Analysis 

SELECT 
    s.product_name,
    SUM((s.selling_price - p.cost_price) * s.quantity) AS profit
FROM sales_data s
JOIN product_data p 
ON s.sku = p.sku
GROUP BY s.product_name
ORDER BY profit DESC;

 -- Category-wise Sales 
SELECT 
    p.category,
    SUM(s.total_amount) AS sales
FROM sales_data s
JOIN product_data p 
ON s.sku = p.sku
GROUP BY p.category;

-- Low Stock Analysis

SELECT 
    sku,
    (opening_stock + purchased_qty - sold_qty) AS closing_stock
FROM inventory_data
WHERE (opening_stock + purchased_qty - sold_qty) < 20;

-- Insights
select Product_Name,sum(Total_Amount) as Top_pro from sales_data;
-- highest selling - Notebook
-- 2024 me sales growth - ha
-- low stock products - 'Eraser'
