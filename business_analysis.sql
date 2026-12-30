-- ============================================================================
-- Week 3: Business Data Analysis Using SQL
-- Compatible with MySQL 8+ and SQLite 3
-- ============================================================================

-- Optional (MySQL):
-- CREATE DATABASE IF NOT EXISTS retail_business_db;
-- USE retail_business_db;

DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS customers;

-- 1. Create Tables
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    region VARCHAR(20) NOT NULL,
    segment VARCHAR(30) NOT NULL,
    signup_date DATE NOT NULL
);

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    product_category VARCHAR(50) NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    discount_pct DECIMAL(5, 2) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 2. Insert Sample Rows into customers (15 rows)
INSERT INTO customers (customer_id, customer_name, city, region, segment, signup_date) VALUES
(101, 'Aarav Sharma',     'Mumbai',    'West',  'Consumer',       '2025-02-14'),
(102, 'Priya Verma',      'Delhi',     'North', 'Corporate',      '2025-03-22'),
(103, 'Rohan Nair',       'Bengaluru', 'South', 'Small Business', '2025-04-10'),
(104, 'Ananya Iyer',      'Chennai',   'South', 'Consumer',       '2025-05-05'),
(105, 'Kabir Mehta',      'Jaipur',    'North', 'Small Business', '2025-06-18'),
(106, 'Neha Kulkarni',    'Pune',      'West',  'Corporate',      '2025-07-09'),
(107, 'Vikram Reddy',     'Hyderabad', 'South', 'Consumer',       '2025-08-01'),
(108, 'Simran Kaur',      'Delhi',     'North', 'Consumer',       '2025-08-25'),
(109, 'Arjun Deshmukh',   'Mumbai',    'West',  'Corporate',      '2025-09-12'),
(110, 'Meera Joshi',      'Jaipur',    'North', 'Consumer',       '2025-10-03'),
(111, 'Siddharth Sen',    'Kolkata',   'East',  'Small Business', '2025-10-20'),
(112, 'Divya Menon',      'Bengaluru', 'South', 'Corporate',      '2025-11-11'),
(113, 'Karan Malhotra',   'Pune',      'West',  'Consumer',       '2025-12-04'),
(114, 'Pooja Agarwal',    'Hyderabad', 'South', 'Small Business', '2026-01-15'),
(115, 'Rahul Bansal',     'Mumbai',    'West',  'Consumer',       '2026-02-08');

-- 3. Insert Sample Rows into sales (30 rows)
INSERT INTO sales (sale_id, customer_id, order_date, product_category, product_name, quantity, unit_price, discount_pct, payment_method) VALUES
(1001, 101, '2026-01-12', 'Electronics',    'Wireless Earbuds',     2, 2499.00, 10.00, 'UPI'),
(1002, 102, '2026-01-18', 'Electronics',    '27-inch Monitor',      3, 14999.00, 5.00, 'Credit Card'),
(1003, 103, '2026-02-04', 'Office',         'Ergonomic Chair',      4, 7999.00, 10.00, 'Net Banking'),
(1004, 104, '2026-02-15', 'Apparel',        'Running Sneakers',     1, 2899.00,  0.00, 'UPI'),
(1005, 105, '2026-03-02', 'Electronics',    'Mechanical Keyboard',  5, 3899.00, 15.00, 'Credit Card'),
(1006, 106, '2026-03-19', 'Electronics',    'Portable SSD 1TB',     4, 7499.00, 10.00, 'Net Banking'),
(1007, 107, '2026-04-06', 'Home & Kitchen', 'Air Fryer 4L',         1, 5499.00,  5.00, 'UPI'),
(1008, 108, '2026-04-21', 'Apparel',        'Denim Jacket',         2, 2299.00, 10.00, 'Debit Card'),
(1009, 109, '2026-05-10', 'Office',         'Standing Desk',        2, 18500.00, 5.00, 'Credit Card'),
(1010, 110, '2026-05-28', 'Home & Kitchen', 'Ceramic Dinner Set',   2, 2499.00,  0.00, 'UPI'),
(1011, 111, '2026-06-14', 'Office',         'Laser Printer',        2, 11999.00, 10.00, 'Net Banking'),
(1012, 112, '2026-06-29', 'Electronics',    '27-inch Monitor',      4, 14999.00, 10.00, 'Credit Card'),
(1013, 113, '2026-07-07', 'Apparel',        'Cotton Kurta Set',     3, 1499.00,  5.00, 'UPI'),
(1014, 114, '2026-07-23', 'Office',         'Ergonomic Chair',      3, 7999.00, 10.00, 'Credit Card'),
(1015, 115, '2026-08-11', 'Home & Kitchen', 'Electric Kettle',      2, 1399.00,  0.00, 'Cash on Delivery'),
(1016, 101, '2026-08-26', 'Electronics',    'Smart Watch',          1, 4999.00, 10.00, 'UPI'),
(1017, 102, '2026-09-09', 'Office',         'Standing Desk',        3, 18500.00, 10.00, 'Net Banking'),
(1018, 103, '2026-09-22', 'Electronics',    'USB-C Hub',            6, 1699.00,  5.00, 'UPI'),
(1019, 105, '2026-10-05', 'Office',         'Laser Printer',        1, 11999.00, 15.00, 'Credit Card'),
(1020, 106, '2026-10-16', 'Electronics',    '27-inch Monitor',      2, 14999.00, 10.00, 'Credit Card'),
(1021, 107, '2026-10-27', 'Apparel',        'Running Sneakers',     2, 2899.00, 15.00, 'UPI'),
(1022, 109, '2026-11-04', 'Electronics',    'Portable SSD 1TB',     5, 7499.00, 15.00, 'Credit Card'),
(1023, 110, '2026-11-12', 'Home & Kitchen', 'Air Fryer 4L',         2, 5499.00, 15.00, 'UPI'),
(1024, 112, '2026-11-19', 'Office',         'Ergonomic Chair',      5, 7999.00, 15.00, 'Net Banking'),
(1025, 114, '2026-11-28', 'Electronics',    'Bluetooth Speaker',    4, 3299.00, 10.00, 'UPI'),
(1026, 101, '2026-12-03', 'Apparel',        'Formal Shirt',         3, 1199.00, 10.00, 'Debit Card'),
(1027, 104, '2026-12-09', 'Home & Kitchen', 'LED Desk Lamp',        2, 1299.00,  5.00, 'UPI'),
(1028, 108, '2026-12-14', 'Electronics',    'Wireless Earbuds',     2, 2499.00, 15.00, 'UPI'),
(1029, 111, '2026-12-19', 'Electronics',    'Mechanical Keyboard',  3, 3899.00, 10.00, 'Credit Card'),
(1030, 115, '2026-12-22', 'Home & Kitchen', 'Ceramic Dinner Set',   1, 2499.00, 10.00, 'Cash on Delivery');

-- ============================================================================
-- 4. Analytical Queries (SELECT, WHERE, ORDER BY, GROUP BY, INNER JOIN)
-- ============================================================================

-- Query 1 (SELECT): Preview all customers
SELECT customer_id, customer_name, city, region, segment
FROM customers
LIMIT 10;

-- Query 2 (WHERE): High-value orders with net sales >= 15,000 INR
SELECT
    sale_id,
    order_date,
    product_category,
    product_name,
    quantity,
    ROUND(quantity * unit_price * (1 - discount_pct / 100.0), 2) AS net_sales_inr,
    payment_method
FROM sales
WHERE (quantity * unit_price * (1 - discount_pct / 100.0)) >= 15000
ORDER BY net_sales_inr DESC;

-- Query 3 (ORDER BY): Top 5 highest-revenue individual orders
SELECT
    sale_id,
    order_date,
    product_name,
    quantity,
    unit_price,
    discount_pct,
    ROUND(quantity * unit_price * (1 - discount_pct / 100.0), 2) AS net_sales_inr
FROM sales
ORDER BY net_sales_inr DESC
LIMIT 5;

-- Query 4 (GROUP BY): Revenue, orders, and units sold by product category
SELECT
    product_category,
    COUNT(sale_id) AS total_orders,
    SUM(quantity) AS total_units,
    ROUND(SUM(quantity * unit_price * (1 - discount_pct / 100.0)), 2) AS total_net_revenue_inr,
    ROUND(AVG(quantity * unit_price * (1 - discount_pct / 100.0)), 2) AS avg_order_value_inr
FROM sales
GROUP BY product_category
ORDER BY total_net_revenue_inr DESC;

-- Query 5 (GROUP BY): Orders and revenue by payment method
SELECT
    payment_method,
    COUNT(sale_id) AS total_orders,
    ROUND(SUM(quantity * unit_price * (1 - discount_pct / 100.0)), 2) AS total_net_revenue_inr
FROM sales
GROUP BY payment_method
ORDER BY total_net_revenue_inr DESC;

-- Query 6 (INNER JOIN): City-wise revenue combining customers and sales
SELECT
    c.city,
    c.region,
    COUNT(DISTINCT c.customer_id) AS active_customers,
    COUNT(s.sale_id) AS total_orders,
    ROUND(SUM(s.quantity * s.unit_price * (1 - s.discount_pct / 100.0)), 2) AS total_net_revenue_inr
FROM customers c
INNER JOIN sales s ON c.customer_id = s.customer_id
GROUP BY c.city, c.region
ORDER BY total_net_revenue_inr DESC;

-- Query 7 (INNER JOIN): Customer segment performance combining customers and sales
SELECT
    c.segment,
    COUNT(DISTINCT c.customer_id) AS customer_count,
    COUNT(s.sale_id) AS total_orders,
    ROUND(SUM(s.quantity * s.unit_price * (1 - s.discount_pct / 100.0)), 2) AS total_net_revenue_inr,
    ROUND(AVG(s.quantity * s.unit_price * (1 - s.discount_pct / 100.0)), 2) AS avg_order_value_inr
FROM customers c
INNER JOIN sales s ON c.customer_id = s.customer_id
GROUP BY c.segment
ORDER BY total_net_revenue_inr DESC;

