CREATE DATABASE zepto_db;
USE zepto_db;
CREATE TABLE zepto_sales (
    order_id INT,
    order_date DATE,
    city VARCHAR(50),
    product_category VARCHAR(50),
    quantity INT,
    price INT,
    discount INT,
    payment_type VARCHAR(20),
    customer_rating FLOAT
);

SELECT COUNT(*) FROM zepto_sales;
SELECT * FROM zepto_sales LIMIT 10;

-- City-wise sales
SELECT city, SUM(price) AS total_sales
FROM zepto_sales
GROUP BY city
ORDER BY total_sales DESC;

-- Category-wise sales
SELECT product_category, SUM(price) AS total_sales
FROM zepto_sales
GROUP BY product_category;

-- Payment analysis
SELECT payment_type, COUNT(*) AS orders
FROM zepto_sales
GROUP BY payment_type;





