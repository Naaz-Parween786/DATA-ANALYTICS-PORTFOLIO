# 🎵 KalaStream India: SaaS Subscription Revenue, Churn & Cohort Retention Analysis (SQLite + Python)

## 📌 1. Business Problem & Context
**KalaStream India** is a simulated B2C music and podcast streaming platform (headquartered in Bengaluru and serving **15 cities across 6 Indian states**: *Jharkhand, Karnataka, Maharashtra, West Bengal, Telangana, and Delhi NCR*). Across **29,400 unique subscribers** and **146,852 monthly billing invoices**, leadership needed to uncover why Monthly Recurring Revenue (MRR) growth was plateauing and identify where revenue was leaking.

### Subscription Tiers Evaluated (All Plans Include Offline Downloads)
* **Basic (`₹349 / month`):** Single-device mobile streaming + offline downloads.
* **Pro (`₹999 / month`):** Multi-device family streaming (up to 4 devices) + offline downloads + lossless audio & ad-free podcasts.
* **Enterprise Annual VIP (`₹2,999 / year`):** Individual all-access annual pass (`₹249.92/mo` normalized MRR) + offline downloads + early concert & podcast access.

---

## 🛠️ 2. Tech Stack & ELT Pipeline Architecture
* **Database & Query Engine:** `SQLite` (`sqlite3`) executed inside **VS Code Jupyter Notebook (`.ipynb`)** via `pandas.read_sql_query()`.
* **Synthetic Data Generation:** `Python` (`Faker`, `NumPy`, `Pandas`) generating `206,252` realistic, intentionally messy raw records (`raw_users`, `raw_subscriptions`, `raw_monthly_invoices`).
* **Data Visualization:** `Matplotlib` & `Seaborn` (Monthly Net Revenue Trendline + 12-Month Cohort Retention Heatmap).

---

## 🔍 3. SQL Techniques & Analytical Workflow
1. **ELT Data Hygiene & Deduplication (`UPPER`, `TRIM`, `COALESCE`, `WITH` CTE + `ROW_NUMBER()`):**
   * Standardized inconsistent city casing/whitespace (e.g., `'Ranchi'`, `'ranchi'`, `' RANCHI '` ➔ `'RANCHI'`), imputed missing acquisition channels as `'Unknown'`, and removed **600 duplicate user profiles** (`30,000` raw ➔ `29,400` clean subscribers).
   * Normalized annual `₹2,999` plans into monthly recurring equivalents (`CASE WHEN billing_cycle = 'Annual' THEN ROUND(billed_amount / 12.0, 2)`).
2. **Month-over-Month Revenue Momentum (`STRFTIME`, `LAG() OVER`):**
   * Tracked monthly collected revenue from **₹26.65 Lakhs** (`Jan 2025`) to **₹121.11 Lakhs** (`Oct 2025`), isolating late-year dips caused by acquisition cutoff and natural churn.
3. **Top Subscriber Ranking by State (`DENSE_RANK() OVER (PARTITION BY state ...)`):**
   * Ranked top-spending loyal subscribers across each Indian state without skipping rank numbers on ties.
4. **Channel Revenue vs. Payment Leakage (`CASE WHEN` inside `SUM`):**
   * Evaluated collected revenue against `Failed` and `Refunded` invoice leakage across all acquisition channels.
5. **12-Month Cohort Retention Matrix (`Multi-CTEs`, `CAST` Date Math, `Pandas Pivot`):**
   * Built a 12-month (`Months 0–11`) cohort retention matrix tracking subscriber survival by monthly signup group.

---

## 📊 4. Key Analytical Findings & Recommendations
* **First-Month Onboarding Drop-Off:** Retention drops sharply between **Month 0 (`100%`)** and **Month 1 (`73%–81%`)** (~20–27% early churn), before stabilizing around **51%–54%** from Month 5 onward—highlighting the need for a 30-day onboarding engagement campaign.
* **Acquisition Channel Performance:** **Organic** generated the highest collected revenue (**₹3.31 Crore**), while **Paid Ads** recorded the highest payment failure/refund leakage (**12.56%**) and requires automated UPI/card payment retry reminders.
* **Long-Term Subscriber Loyalty:** 12-month retained `Pro` subscribers (`₹11,988` annual LTV) represent KalaStream's highest-value user segment across Delhi NCR, Karnataka, Maharashtra, and Jharkhand.

---

## 📂 5. Repository Files & Documentation
* `saas_cohort_sql_analysis.ipynb` — Complete end-to-end Jupyter Notebook containing data generation, SQL ELT cleaning, CTEs, Window Functions, Cohort Matrix, and Matplotlib/Seaborn charts.
* `KalaStream_India_SQL_Case_Study.pdf` — Detailed executive case study covering the business problem, schema architecture, methodology, analytical findings, and strategic recommendations.
