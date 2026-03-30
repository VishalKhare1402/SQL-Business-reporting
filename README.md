# 🗄️ SQL-Based Business Reporting & Analysis

![MySQL](https://img.shields.io/badge/Database-MySQL-4479A1?style=flat&logo=mysql&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/Database-PostgreSQL-336791?style=flat&logo=postgresql&logoColor=white)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

> A structured SQL project focused on business reporting — using joins, aggregations, and time-based queries to extract actionable insights from relational databases.

---

## 📌 Project Overview

This project demonstrates SQL-based data analysis for business reporting. Using MySQL/PostgreSQL, it covers query design for performance summaries, category-level insights, regional analysis, and trend tracking — validated against raw datasets for accuracy.

---

## 🎯 Objectives

- Write structured SQL queries to generate business summary reports
- Identify top-performing product categories and regions
- Perform time-based trend analysis
- Validate query outputs against source data for accuracy

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|------|---------|
| MySQL / PostgreSQL | Query execution and database management |
| SQL Clauses | SELECT, JOIN, GROUP BY, WHERE, HAVING, ORDER BY |
| Subqueries & CTEs | Complex multi-step logic |
| Date Functions | Time-based trend analysis |

---

## 📂 Project Structure

```
sql-business-reporting/
│
├── datasets/
│   ├── orders.csv               # Orders dataset
│   ├── customers.csv            # Customer master data
│   ├── products.csv             # Product catalog
│   └── regions.csv              # Region mapping
│
├── queries/
│   ├── 01_top_categories.sql    # Top performing categories
│   ├── 02_regional_summary.sql  # Regional revenue breakdown
│   ├── 03_monthly_trends.sql    # Month-over-month trends
│   ├── 04_customer_analysis.sql # Customer segmentation
│   └── 05_validation_checks.sql # Data validation queries
│
├── outputs/
│   └── query_results_summary.xlsx  # Exported query results
│
└── README.md
```

---

## 🔍 Key Queries & Analysis

### 1. Top Performing Categories
```sql
SELECT 
    category_name,
    COUNT(order_id) AS total_orders,
    SUM(revenue) AS total_revenue,
    ROUND(AVG(revenue), 2) AS avg_order_value
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY category_name
HAVING SUM(revenue) > 10000
ORDER BY total_revenue DESC
LIMIT 10;
```

### 2. Regional Revenue Summary
```sql
SELECT 
    r.region_name,
    COUNT(DISTINCT o.customer_id) AS unique_customers,
    SUM(o.revenue) AS total_revenue,
    ROUND(SUM(o.revenue) * 100.0 / SUM(SUM(o.revenue)) OVER(), 2) AS revenue_share_pct
FROM orders o
JOIN regions r ON o.region_id = r.region_id
GROUP BY r.region_name
ORDER BY total_revenue DESC;
```

### 3. Monthly Trend Analysis
```sql
SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    COUNT(order_id) AS total_orders,
    SUM(revenue) AS monthly_revenue,
    SUM(revenue) - LAG(SUM(revenue)) OVER (ORDER BY DATE_FORMAT(order_date, '%Y-%m')) AS mom_change
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;
```

### 4. Customer Segmentation (High Value vs Regular)
```sql
SELECT 
    customer_id,
    customer_name,
    SUM(revenue) AS total_spent,
    COUNT(order_id) AS order_count,
    CASE 
        WHEN SUM(revenue) > 50000 THEN 'High Value'
        WHEN SUM(revenue) > 20000 THEN 'Mid Value'
        ELSE 'Regular'
    END AS customer_segment
FROM orders o
JOIN customers c USING(customer_id)
GROUP BY customer_id, customer_name
ORDER BY total_spent DESC;
```

### 5. Validation Query (Checking totals)
```sql
-- Validate: sum of category revenues should equal total order revenue
SELECT 
    SUM(revenue) AS total_from_orders,
    (SELECT SUM(revenue) FROM category_summary) AS total_from_categories,
    ABS(SUM(revenue) - (SELECT SUM(revenue) FROM category_summary)) AS discrepancy
FROM orders;
```

---

## 📈 Key Insights

- **Top Category:** Electronics contributed ~40% of total revenue
- **Best Region:** North region had highest order volume and revenue
- **Peak Month:** Q4 showed 23% revenue growth over Q3
- **Customer Insight:** Top 10% of customers drove ~60% of total revenue

---

## 💡 Skills Demonstrated

- Writing complex SQL with multi-table JOINs
- Aggregation and GROUP BY with HAVING filters
- Window functions (LAG, SUM OVER) for trend analysis
- Subqueries and CTEs for multi-step logic
- Output validation against raw datasets

---

## 🚀 How to Use

1. Clone this repository
2. Import the CSV files from `datasets/` into your MySQL or PostgreSQL database
3. Run queries from the `queries/` folder in sequence (01 → 05)
4. View exported results in `outputs/query_results_summary.xlsx`

### Database Setup
```sql
CREATE DATABASE business_reporting;
USE business_reporting;

-- Then import CSVs as tables:
-- orders, customers, products, regions
```

---

## 👤 Author

**Vishal Khare**
📧 vishalkhare54@gmail.com
🔗 [LinkedIn](https://www.linkedin.com/in/vishalkhare9bb31436b)
🐙 [GitHub](https://github.com/VishalKhare1402)
