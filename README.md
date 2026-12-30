# Week 3 — Business Data Analysis Using SQL

A practical SQL business analysis project built with two relational tables (`customers` and `sales`), demonstrating `SELECT`, `WHERE`, `ORDER BY`, `GROUP BY`, and `INNER JOIN` queries to uncover revenue, segment, city, and payment insights.

## Files Included

```text
business_analysis.sql   # Table schemas, sample data inserts, and 7 analytical SQL queries
business_insights.md    # Concise summary of key business findings
query_results.txt       # Verified output tables from running all queries
README.md               # Project overview and usage instructions
```

## Database Schema

- **`customers`** (`customer_id`, `customer_name`, `city`, `region`, `segment`, `signup_date`) — 15 customers across 8 Indian cities and 3 segments (`Consumer`, `Corporate`, `Small Business`).
- **`sales`** (`sale_id`, `customer_id`, `order_date`, `product_category`, `product_name`, `quantity`, `unit_price`, `discount_pct`, `payment_method`) — 30 sales transactions linked via `customer_id`.

## SQL Concepts Covered

- **DDL & DML:** `CREATE TABLE`, `PRIMARY KEY`, `FOREIGN KEY`, `INSERT INTO`
- **Filtering & Sorting:** `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`
- **Aggregations:** `GROUP BY`, `COUNT`, `COUNT(DISTINCT ...)`, `SUM`, `AVG`, `ROUND`
- **Relational Joins:** `INNER JOIN` combining `customers` and `sales` for city-wise and segment-wise revenue analysis

## Quick Insights Snapshot

- **Total Net Revenue:** ₹492,360.55 across 30 orders (82 units)
- **Top Category:** Electronics (₹244,513.25, 49.7% of revenue)
- **Top Segment:** Corporate (₹301,704.65, 61.3% of revenue)
- **Top City:** Bengaluru (₹126,472.85)
- **Most Frequent Payment Method:** UPI (12 orders) | **Highest Revenue Payment Method:** Credit Card (₹249,657.00)

## How to Run

### MySQL
```bash
mysql -u root -p < business_analysis.sql
```

### SQLite
```bash
sqlite3 :memory: < business_analysis.sql
```
