# 📉 Telecom Customer Churn & Revenue Retention Analysis

![Telecom Churn Dashboard](./churn_dashboard.png)

### 🎥 Live Interactive Demo
![Interactive Dashboard Demo](./churn_demo.gif)


## 1. Business Problem
A subscription telecom provider serving **7,043 residential customers** experienced a **26.5% churn rate (1,869 lost subscribers)**, leaking **$139,131 in Monthly Recurring Revenue (MRR)** (~$1.67M annualized). Leadership needed visibility into which contract structures, service tiers, and tenure cohorts drove this attrition.

## 2. Tools & Analytical Techniques
* **Microsoft Excel:** Data cleaning & standardization (resolving 11 blank `TotalCharges` entries for `tenure = 0` accounts).
* **Feature Engineering:** Engineered lifecycle **Tenure Cohorts** (`0–1 Year`, `1–2 Years`, `2–4 Years`, `4+ Years`), **Charge Tiers** (`Low <$35`, `Medium $35-$70`, `High >$70`), and **Monthly Revenue at Risk (`Churn_MRR`)**.
* **Interactive BI Dashboard:** Built dynamic PivotTables, attrition trend charts, and cross-filtered **Slicers** (`Contract`, `InternetService`) paired with an embedded retention action plan.

## 3. Key Findings & Recommendations

| Driver | Key Insight | Strategic Action |
| :--- | :--- | :--- |
| **Contract Type** | **Month-to-Month** users churn at **42.7%** (15x higher than 2-Year plans at **2.8%**) | Offer a 15% discount or free speed upgrade to migrate monthly users onto 1-Year plans (**~$18K+ MRR saved**) |
| **Early Tenure** | **47.4%** of new customers churn within their **first year (`0–1 Year`)** | Launch automated 30-, 60-, and 90-day onboarding check-ins and loyalty perks |
| **Service & Spend** | **High-tier Fiber Optic (`>$70`)** users churn at **62.5%** (vs. **19.0%** overall DSL) | Audit Fiber network reliability, router hardware, and competitive pricing |

## 4. Project Files
* 📊 [`Telco-Customer-Churn.xlsx`](./Telco-Customer-Churn.xlsx) — Complete interactive Excel workbook & dashboard
* 📄 [`Telecom_Churn_Case_Study.pdf`](./Telecom_Churn_Case_Study.pdf) — Full executive case study report
