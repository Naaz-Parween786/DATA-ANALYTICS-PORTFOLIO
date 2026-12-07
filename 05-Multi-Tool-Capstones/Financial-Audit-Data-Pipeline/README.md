# 🏦 Financial Audit Data Pipeline & Power BI Dashboard (Internship Capstone)

![Financial Audit Power BI Dashboard](./powerbi_audit_dashboard.png)

### 🎥 Live Interactive Demo (Date Hierarchy & Cross-Filtering)
![Power BI Dashboard Demo](./powerbi_audit_demo.gif)

## 1. Project Overview & Business Objective
Developed during my **Data Analytics Internship at Internship Studio**, this end-to-end data pipeline extracts active user profiles from an enterprise SQLite database, parses 100,000 unstructured server logs using Python Regular Expressions, reconciles multi-currency EUR-to-USD transactions, and delivers an interactive Power BI executive report.

## 2. Tech Stack & Architecture
* **SQL (SQLite):** Used Common Table Expressions (CTEs) and `ROW_NUMBER()` window functions to deduplicate status logs and isolate **14,183 unique Active users** with zero duplicates.
* **Python (Pandas, Regex, Matplotlib):** Filtered out **5,098 `ERROR` logs** and parsed **94,902 valid transactions** in **1.15 seconds** (60x faster than the 120s SLA), forward-filling 104 missing weekend EUR-to-USD exchange rates (`.ffill()`).
* **Power BI & DAX:** Modeled **53,899 active-user transactions ($148.27M USD revenue across 13,888 active customers)** with custom DAX measures, monthly USD revenue trends, Top-5 customer rankings, and multi-level Date Slicers (`Year`, `Quarter`, `Month`, `Day`).

## 3. Project Files
* 📓 [`Financial_Audit_Capstone.ipynb`](./Financial_Audit_Capstone.ipynb) — SQL + Python ETL, Regex parsing, reconciliation & performance benchmark notebook
* 📊 [`Financial_Audit_Dashboard.pbix`](./Financial_Audit_Dashboard.pbix) — Interactive Power BI executive report
* 📄 [`Financial_Audit_Project_Report.pdf`](./Financial_Audit_Project_Report.pdf) — Full technical documentation & validation report
