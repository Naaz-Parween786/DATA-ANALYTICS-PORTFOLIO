# 📉 Retail Profitability & Discount Optimization Dashboard

![Superstore Executive Dashboard](./superstore_dashboard.png)

### 🎥 Live Interactive Demo (Slicers & VBA Macros)
![Superstore Interactive Demo](./superstore_demo.gif)

## 1. Business Problem
**Superstore**, a national US retail chain across 4 regions (*West, East, Central, South*), achieved strong top-line revenue growth (**+20.4% YoY** in 2017 to **$2,297,201** cumulative sales). However, overall **net profit margin contracted by -0.7% YoY** (dropping from `13.4%` in 2016 to `12.7%` in 2017) due to unmonitored sales discounting.

## 2. Tools & Analytical Techniques
* **Power Query (ETL):** Automated ingestion and cleaning of 9,994 order records (`Clean_Orders`), auditing `Row ID` uniqueness and engineering `Year`, `Month Name`, and `Shipping_Days`.
* **Relational Data Enrichment (`XLOOKUP` & `INDEX-MATCH`):** Connected HR and Logistics lookup tables (`Managers_Tbl` and `SLA_Tbl`) to assign Regional Managers and classify delivery SLAs.
* **CFO-Accurate Margin & What-If Modeling (`Calculated Fields`, `IF`, `SUMIFS`):**
  * Built PivotTable **Weighted Margin (`= Profit / Sales`) Calculated Fields** to prevent unweighted row-average distortion.
  * Engineered a **20% Discount Cap Simulator** (`Simulated_Profit_20Cap`) modeling profit recovery if discounts above `20%` are capped at `20%`.
* **Executive BI Dashboard & VBA Automation (`.xlsm`):** Built synchronized multi-table **Slicers**, a Dual-Axis Combo Chart, Diverging Discount Erosion Chart, Sub-Category P&L Ranking, live Linked Picture Scorecard, and **2 VBA Macros** (`Reset_And_Refresh_Dashboard` and `Export_Executive_PDF`).

## 3. Key Findings & Strategic Recommendations

| Analytical Focus | Key Insight | Strategic Action & Quantified Impact |
| :--- | :--- | :--- |
| **Discount Breaking Point** | Orders at `0%–20%` discount stay profitable (`+$25` to `+$96`/order); `21%+` flips negative (`-$46` to `-$107`/order) | Enforce a hard **20% POS discount ceiling** requiring Regional Manager sign-off above 20% |
| **What-If Recovery** | Capping historical discounts at `20%` lifts total net profit from `$286,397` to **`$505,588`** | Recovers **+$219,191 (+76.5%)** in pure net profit |
| **Product Profit Leaks** | **Copiers (`+$55.6K`)** & **Phones (`+$44.5K`)** drive profit, while **Tables (`-$17.7K`)** & **Bookcases (`-$3.5K`)** bleed cash | Eliminate standalone discounting on bulky furniture; bundle with high-margin accessories |
| **Regional Accountability** | **West (Anna Andreadi)** leads at **`14.9%` net margin**, whereas **Central (Kelly Williams)** lags at **`7.9%` margin** | Audit Central Region discount overrides to lift margin toward the `12.5%` company benchmark |

## 4. Project Files
* 📊 [`SuperStore_Profit_Optimization.xlsm`](./SuperStore_Profit_Optimization.xlsm) — Complete macro-enabled workbook with Power Query ETL, What-If simulator, dashboard, and VBA buttons
* 📄 [`Superstore_Profit_Case_Study.pdf`](./Superstore_Profit_Case_Study.pdf) — Full executive case study report
