-- =============================================================
-- PROJECT 2: SQL-Based Business Reporting & Analysis
-- Database: MySQL / PostgreSQL compatible
-- Author: Vishal Khare
-- =============================================================

-- ──────────────────────────────────────────
-- SECTION 0: DATABASE & TABLE SETUP
-- ──────────────────────────────────────────

CREATE DATABASE IF NOT EXISTS business_reporting;
USE business_reporting;

-- Drop tables if they exist (for clean re-run)
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS regions;

-- Regions master table
CREATE TABLE regions (
    region_id   INT PRIMARY KEY,
    region_name VARCHAR(50) NOT NULL
);

-- Customers master table
CREATE TABLE customers (
    customer_id   VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(100),
    region_id     INT,
    FOREIGN KEY (region_id) REFERENCES regions(region_id)
);

-- Products master table
CREATE TABLE products (
    product_id    VARCHAR(10) PRIMARY KEY,
    product_name  VARCHAR(100),
    category      VARCHAR(50),
    unit_price    DECIMAL(10,2)
);

-- Orders fact table
CREATE TABLE orders (
    order_id      VARCHAR(10) PRIMARY KEY,
    customer_id   VARCHAR(10),
    product_id    VARCHAR(10),
    order_date    DATE,
    quantity      INT,
    discount      DECIMAL(4,2),
    revenue       DECIMAL(12,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id)  REFERENCES products(product_id)
);

-- ──────────────────────────────────────────
-- SECTION 1: SAMPLE DATA (INSERT)
-- ──────────────────────────────────────────

INSERT INTO regions VALUES
(1,'North'), (2,'South'), (3,'East'), (4,'West');

INSERT INTO customers VALUES
('CUST101','Amit Sharma',    1),
('CUST102','Priya Verma',    2),
('CUST103','Ravi Kumar',     3),
('CUST104','Sunita Patel',   4),
('CUST105','Deepak Joshi',   1),
('CUST106','Neha Singh',     2),
('CUST107','Rahul Gupta',    3),
('CUST108','Pooja Mehta',    4),
('CUST109','Vikas Yadav',    1),
('CUST110','Kavita Nair',    2);

INSERT INTO products VALUES
('P001','Laptop',      'Electronics', 45000.00),
('P002','Mobile',      'Electronics', 18000.00),
('P003','T-Shirt',     'Clothing',     1200.00),
('P004','Jeans',       'Clothing',     2500.00),
('P005','Chair',       'Furniture',    8000.00),
('P006','Table',       'Furniture',   15000.00),
('P007','Notebook',    'Stationery',    300.00),
('P008','Pen Set',     'Stationery',    150.00),
('P009','Mixer',       'Appliances',   4500.00),
('P010','Headphones',  'Electronics',  3500.00);

INSERT INTO orders VALUES
('ORD1001','CUST101','P001','2024-01-15',1,0.00,45000.00),
('ORD1002','CUST102','P003','2024-01-22',3,0.10, 3240.00),
('ORD1003','CUST103','P006','2024-02-05',2,0.05,28500.00),
('ORD1004','CUST104','P002','2024-02-18',1,0.00,18000.00),
('ORD1005','CUST105','P009','2024-03-10',2,0.15, 7650.00),
('ORD1006','CUST106','P007','2024-03-25',5,0.00, 1500.00),
('ORD1007','CUST107','P001','2024-04-08',1,0.10,40500.00),
('ORD1008','CUST108','P004','2024-04-17',4,0.05, 9500.00),
('ORD1009','CUST109','P010','2024-05-02',2,0.00, 7000.00),
('ORD1010','CUST110','P002','2024-05-19',1,0.10,16200.00),
('ORD1011','CUST101','P005','2024-06-01',2,0.00,16000.00),
('ORD1012','CUST102','P008','2024-06-14',10,0.00, 1500.00),
('ORD1013','CUST103','P001','2024-07-03',1,0.15,38250.00),
('ORD1014','CUST104','P009','2024-07-22',1,0.05, 4275.00),
('ORD1015','CUST105','P003','2024-08-11',6,0.10, 6480.00),
('ORD1016','CUST106','P006','2024-08-28',1,0.00,15000.00),
('ORD1017','CUST107','P002','2024-09-09',2,0.05,34200.00),
('ORD1018','CUST108','P010','2024-09-20',3,0.10, 9450.00),
('ORD1019','CUST109','P004','2024-10-05',2,0.00, 5000.00),
('ORD1020','CUST110','P001','2024-10-18',1,0.20,36000.00),
('ORD1021','CUST101','P007','2024-11-02',8,0.00, 2400.00),
('ORD1022','CUST102','P005','2024-11-15',1,0.05, 7600.00),
('ORD1023','CUST103','P002','2024-12-01',2,0.10,32400.00),
('ORD1024','CUST104','P003','2024-12-20',4,0.00, 4800.00),
('ORD1025','CUST105','P010','2024-12-28',1,0.05, 3325.00);

-- ──────────────────────────────────────────
-- SECTION 2: TOP PERFORMING CATEGORIES
-- ──────────────────────────────────────────

-- Q1: Revenue and order count by category
SELECT
    p.category                              AS Category,
    COUNT(o.order_id)                       AS Total_Orders,
    SUM(o.revenue)                          AS Total_Revenue,
    ROUND(AVG(o.revenue), 2)               AS Avg_Order_Value,
    ROUND(SUM(o.revenue) * 100.0 /
          (SELECT SUM(revenue) FROM orders), 2) AS Revenue_Share_Pct
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY Total_Revenue DESC;

-- Q2: Top 5 individual products by revenue
SELECT
    p.product_name                          AS Product,
    p.category                             AS Category,
    COUNT(o.order_id)                      AS Times_Ordered,
    SUM(o.quantity)                        AS Units_Sold,
    SUM(o.revenue)                         AS Total_Revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name, p.category
ORDER BY Total_Revenue DESC
LIMIT 5;

-- ──────────────────────────────────────────
-- SECTION 3: REGIONAL REVENUE BREAKDOWN
-- ──────────────────────────────────────────

-- Q3: Revenue summary by region
SELECT
    r.region_name                          AS Region,
    COUNT(DISTINCT o.customer_id)          AS Unique_Customers,
    COUNT(o.order_id)                      AS Total_Orders,
    SUM(o.revenue)                         AS Total_Revenue,
    ROUND(AVG(o.revenue), 2)              AS Avg_Order_Value,
    ROUND(SUM(o.revenue) * 100.0 /
          (SELECT SUM(revenue) FROM orders), 2) AS Revenue_Share_Pct
FROM orders o
JOIN customers c  ON o.customer_id = c.customer_id
JOIN regions r    ON c.region_id   = r.region_id
GROUP BY r.region_name
ORDER BY Total_Revenue DESC;

-- Q4: Best category per region
SELECT
    r.region_name AS Region,
    p.category    AS Top_Category,
    SUM(o.revenue) AS Category_Revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN regions r   ON c.region_id   = r.region_id
JOIN products p  ON o.product_id  = p.product_id
GROUP BY r.region_name, p.category
HAVING SUM(o.revenue) = (
    SELECT MAX(sub_rev)
    FROM (
        SELECT SUM(o2.revenue) AS sub_rev
        FROM orders o2
        JOIN customers c2 ON o2.customer_id = c2.customer_id
        JOIN products  p2 ON o2.product_id  = p2.product_id
        WHERE c2.region_id = c.region_id
        GROUP BY p2.category
    ) AS sub
)
ORDER BY r.region_name;

-- ──────────────────────────────────────────
-- SECTION 4: MONTHLY TREND ANALYSIS
-- ──────────────────────────────────────────

-- Q5: Month-over-month revenue trend
SELECT
    DATE_FORMAT(order_date, '%Y-%m')       AS Month,
    COUNT(order_id)                        AS Total_Orders,
    SUM(revenue)                           AS Monthly_Revenue,
    ROUND(AVG(revenue), 2)                AS Avg_Order_Value
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY Month;

-- Q6: Quarter-wise performance
SELECT
    CONCAT('Q', QUARTER(order_date), '-', YEAR(order_date)) AS Quarter,
    COUNT(order_id)                                          AS Total_Orders,
    SUM(revenue)                                             AS Quarterly_Revenue,
    ROUND(AVG(revenue), 2)                                  AS Avg_Order_Value
FROM orders
GROUP BY YEAR(order_date), QUARTER(order_date)
ORDER BY YEAR(order_date), QUARTER(order_date);

-- ──────────────────────────────────────────
-- SECTION 5: CUSTOMER ANALYSIS
-- ──────────────────────────────────────────

-- Q7: Customer revenue segmentation
SELECT
    c.customer_id,
    c.customer_name,
    r.region_name,
    COUNT(o.order_id)  AS Total_Orders,
    SUM(o.revenue)     AS Total_Revenue,
    CASE
        WHEN SUM(o.revenue) > 60000 THEN 'High Value'
        WHEN SUM(o.revenue) > 20000 THEN 'Mid Value'
        ELSE 'Regular'
    END AS Customer_Segment
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN regions r   ON c.region_id   = r.region_id
GROUP BY c.customer_id, c.customer_name, r.region_name
ORDER BY Total_Revenue DESC;

-- Q8: Repeat customers (ordered more than once)
SELECT
    c.customer_name,
    COUNT(o.order_id)  AS Order_Count,
    SUM(o.revenue)     AS Total_Revenue,
    MIN(o.order_date)  AS First_Order,
    MAX(o.order_date)  AS Last_Order
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1
ORDER BY Order_Count DESC;

-- ──────────────────────────────────────────
-- SECTION 6: DISCOUNT & MARGIN ANALYSIS
-- ──────────────────────────────────────────

-- Q9: Discount impact on revenue
SELECT
    CASE
        WHEN o.discount = 0    THEN 'No Discount'
        WHEN o.discount <= 0.1 THEN '1-10%'
        WHEN o.discount <= 0.2 THEN '11-20%'
        ELSE '20%+'
    END AS Discount_Band,
    COUNT(o.order_id)   AS Total_Orders,
    SUM(o.revenue)      AS Total_Revenue,
    ROUND(AVG(o.revenue), 2) AS Avg_Order_Value
FROM orders o
GROUP BY Discount_Band
ORDER BY Total_Revenue DESC;

-- ──────────────────────────────────────────
-- SECTION 7: VALIDATION QUERIES
-- ──────────────────────────────────────────

-- Q10: Validate - sum of all revenues
SELECT
    COUNT(*) AS Total_Records,
    SUM(revenue) AS Grand_Total_Revenue,
    MIN(order_date) AS Earliest_Order,
    MAX(order_date) AS Latest_Order
FROM orders;

-- Q11: Check for orphan orders (no matching customer or product)
SELECT COUNT(*) AS Orphan_Orders
FROM orders o
WHERE NOT EXISTS (SELECT 1 FROM customers c WHERE c.customer_id = o.customer_id)
   OR NOT EXISTS (SELECT 1 FROM products  p WHERE p.product_id  = o.product_id);

-- Q12: Revenue reconciliation — orders vs by-category sum
SELECT
    (SELECT SUM(revenue) FROM orders) AS Total_From_Orders,
    SUM(category_revenue)             AS Total_From_Categories,
    ABS((SELECT SUM(revenue) FROM orders) - SUM(category_revenue)) AS Discrepancy
FROM (
    SELECT p.category, SUM(o.revenue) AS category_revenue
    FROM orders o JOIN products p ON o.product_id = p.product_id
    GROUP BY p.category
) AS cat_totals;
