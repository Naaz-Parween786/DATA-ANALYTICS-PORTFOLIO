# 🛒 E-Commerce Operations & Customer Retention Analysis (MySQL)

## 📌 1. Project Overview
Designed a 4-table relational database (`ecommerce_ops`) in **MySQL Workbench** (`customers`, `products`, `orders`, `order_items`) with Primary and Foreign Key constraints to analyze order fulfillment bottlenecks, customer retention, and product-level net revenue.

---

## 🛠️ 2. SQL Concepts & Queries Implemented
* **Data Cleaning & Null Handling (`COALESCE`, `IS NULL`):** Flagged unshipped and cancelled orders with missing shipping dates (`ship_date IS NULL`).
* **Customer Retention & Churn Detection (`LEFT JOIN`, `GROUP BY`, `HAVING`):** Identified repeat buyers (`HAVING COUNT(*) > 1`) and isolated inactive registered users with zero order history.
* **Fulfillment SLA Classification (`DATEDIFF`, `CASE WHEN`):** Calculated order-to-ship cycle time in days and segmented delivered orders into `Fast (<=2 Days)` vs. `Standard (3+ Days)` SLA tiers.
* **Multi-Table Revenue Analysis (3-Table `INNER JOIN`, `ROUND`, `ORDER BY`):** Joined `orders`, `order_items`, and `products` to rank delivered products by net revenue after discounts.
* **Subqueries & Virtual Views (`CREATE OR REPLACE VIEW`):** Filtered below-average budget products via a scalar subquery and created a reusable reporting view (`vw_product_performance`).

---

## 📊 3. Key Analytical Takeaways
* **Top Revenue Driver:** `27-Inch 4K Monitor` generated the highest delivered net revenue (**₹91,200** across 4 units), followed by `ErgoMesh Office Chair` (**₹66,000**).
* **Customer Retention:** 4 of 8 registered customers placed repeat orders (`Aarav Sharma` led with 3 orders), while `Sneha Gupta` (`customer_id: 108`) was flagged for targeted re-engagement.
* **Order Fulfillment:** 9 of 12 orders were successfully delivered (`5` within the 2-day fast SLA), while `3` orders remained cancelled or in processing.

---

## 📂 4. Repository Files
* `ecommerce_ops.sql` — MySQL DDL/DML setup script creating the 4-table relational schema and sample dataset.
* `ecommerce_analysis.sql` — 8 analytical SQL queries covering null handling, joins, SLA segmentation, subqueries, and reporting views.
