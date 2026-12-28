-- ==========================================
-- E-COMMERCE SALES ANALYSIS USING SQL
-- ==========================================

-- STEP 1: Create Sales Orders Table

DROP TABLE IF EXISTS sales_orders;

CREATE TABLE sales_orders (
    order_id INT,
    customer_name VARCHAR(50),
    order_date DATE,
    amount INT
);

INSERT INTO sales_orders VALUES
(101, 'Arun', '2025-01-15', 5000),
(102, 'Bala', '2025-02-20', 3000),
(103, 'Kumar', '2025-03-10', 7000),
(104, 'Ravi', '2025-01-25', 2000),
(105, 'Mani', '2025-04-05', 6000);


-- STEP 2: Create Products Table

DROP TABLE IF EXISTS products;

CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price INT
);

INSERT INTO products VALUES
(1, 'Laptop', 'Electronics', 50000),
(2, 'Mouse', 'Electronics', 800),
(3, 'Chair', 'Furniture', 5000),
(4, 'Keyboard', 'Electronics', 1500);


-- STEP 3: Create Product Orders Table

DROP TABLE IF EXISTS product_orders;

CREATE TABLE product_orders (
    order_id INT,
    product_id INT,
    quantity INT
);

INSERT INTO product_orders VALUES
(101, 1, 2),
(102, 2, 5),
(103, 3, 1),
(104, 99, 3);


-- ==========================================
-- SALES ANALYSIS
-- ==========================================

-- 1. Total Revenue

SELECT SUM(amount) AS total_revenue
FROM sales_orders;


-- 2. Total Orders

SELECT COUNT(*) AS total_orders
FROM sales_orders;


-- 3. Average Order Value

SELECT AVG(amount) AS average_order_value
FROM sales_orders;


-- 4. Highest Order Value

SELECT MAX(amount) AS highest_order_value
FROM sales_orders;


-- 5. Monthly Revenue

SELECT
    strftime('%m', order_date) AS month,
    SUM(amount) AS monthly_revenue
FROM sales_orders
GROUP BY strftime('%m', order_date)
ORDER BY month;


-- 6. Customer Spending

SELECT
    customer_name,
    SUM(amount) AS total_spending
FROM sales_orders
GROUP BY customer_name
ORDER BY total_spending DESC;


-- 7. Highest Spending Customer

SELECT
    customer_name,
    SUM(amount) AS total_spending
FROM sales_orders
GROUP BY customer_name
ORDER BY total_spending DESC
LIMIT 1;


-- ==========================================
-- PRODUCT PERFORMANCE ANALYSIS
-- ==========================================

-- 8. Product-wise Revenue

SELECT
    p.product_name,
    p.category,
    SUM(po.quantity) AS total_quantity,
    p.price,
    SUM(po.quantity * p.price) AS total_revenue
FROM products p
INNER JOIN product_orders po
ON p.product_id = po.product_id
GROUP BY p.product_id, p.product_name, p.category, p.price
ORDER BY total_revenue DESC;