# 🚚 Supply Chain Lead-Time & ABC–XYZ Inventory Optimization

![Supply Chain Executive Dashboard](./supply_chain_dashboard.png)

## 🎬 Live Dashboard & VBA Demo
![Interactive Dashboard Demo](./supply_chain_demo.gif)

---

## 📌 1. Executive Summary & Business Problem
A national US retail distributor operating across **6 regional warehouse hubs** and **47 product SKUs** experienced inconsistent customer delivery speeds (**20.3 days** average wait) and uniform stocking rules across high-value and slow-moving products.

**Core Objectives:**
1. Separate total cycle time into **Procurement**, **Warehouse Fulfillment**, and **Carrier Transit** stages to pinpoint operational bottlenecks.
2. Monitor **5-day warehouse fulfillment SLA compliance** across all 6 hubs (`36.8%` overall On-Time SLA).
3. Classify all 47 SKUs using an **ABC–XYZ Inventory Risk Matrix** so inventory planners can prioritize safety stock for top-revenue products.

---

## 🛠️ 2. Tech Stack & Analytical Architecture
* **Power Query (ETL):** Standardized mixed `DD/MM/YYYY` date columns (`ProcuredDate`, `OrderDate`, `ShipDate`, `DeliveryDate`) via regional locale parsing, cleaned `_` ID prefixes, and engineered 7 operational and financial columns (`Procurement_Lead_Days`, `Fulfillment_Lead_Days`, `Transit_Days`, `Net_Revenue`, `Total_COGS`, `Gross_Profit`, `SLA_Status`) across **7,991 orders** (`2018–2020`).
* **Power Pivot Star Schema & DAX:** Built a `1:*` relational Star Schema linking `Fact_Orders` to `Dim_Warehouses`, `Dim_Products`, and an automatic `Calendar` table, authoring dynamic DAX measures (`Total Revenue`, `Gross Margin %`, `On-Time SLA %`, `Avg Delivery Days`, `Avg Total Lead Time`).
* **ABC–XYZ Inventory Matrix & Dynamic Arrays:** Combined Pareto cumulative revenue ranking (`A`: top 80%, `B`: next 15%, `C`: bottom 5%) with monthly demand Coefficient of Variation (`STDEV.S / AVERAGE` for `X` steady vs. `Y` seasonal demand) and built a live `INDEX` + `SORT` + `FILTER` + `CHOOSE` Priority Action Center.
* **Dashboard UX & VBA Automation:** Designed a Forest Obsidian & Electric Teal executive interface with custom-styled Slicers (`Year`, `Sales Channel`, `Hub Region`), dynamic `$M / $K` conditional number formatting, and **3 VBA Macros** (`Clear_All_Slicers`, `Refresh_Data_Model`, `Export_Executive_PDF`).

---

## 📊 3. Key Analytical Findings
* **High Revenue Concentration (`78.7%`):** **`35` Class A VIP SKUs** generate **`$57.48M`** of the company's **`$73.04M`** total net revenue (`29.1%` Gross Margin), led by **`22` seasonal Class AY SKUs** accounting for **`48.4%`** of total sales.
* **Warehouse Fulfillment Bottleneck (`36.8%` On-Time SLA):** Customer order-to-delivery averages **`20.3 days`** (`~14.3 days` internal warehouse picking/packing vs. `~6.0 days` carrier transit), demonstrating that internal warehouse operations—not shipping carriers—drive delivery delays.
* **High-Impact SLA Exceptions:** Isolated top Class A revenue drivers suffering from sub-34% On-Time SLA compliance, led by **`SKU-038`** (`$1.67M` revenue, `29.0%` SLA), **`SKU-046`** (`$1.59M` revenue, `30.8%` SLA), and **`SKU-002`** (`$1.77M` revenue, `33.5%` SLA).

---

## 💡 4. Strategic Recommendations
1. **Protect Class AY Inventory (`48.4%` Revenue Share):** Establish automated reorder triggers and seasonal safety-stock buffers for the `22` Class AY SKUs ahead of peak demand spikes to prevent stockouts.
2. **Audit Warehouse Picking Workflows:** Reallocate picking/packing staff toward high-delay hubs and streamline staging for the **Top 8 Class A low-SLA SKUs** (`SKU-038`, `SKU-046`, `SKU-016`, `SKU-002`) to lift On-Time SLA compliance from `36.8%` toward `65%+`.
3. **Adopt Tiered Replenishment Policies:** Maintain automated replenishment for steady **Class AX** products (`13 SKUs`, `30.3%` revenue) while switching low-revenue **Class CY** items (`4 SKUs`, `6.6%` revenue) to lean order-on-demand replenishment.

---

## 📂 5. Repository Files
* `Supply_Chain_Inventory_Optimization.xlsm` — Macro-enabled Excel workbook containing Power Query ETL, Power Pivot Star Schema, DAX measures, ABC–XYZ Matrix, Interactive Dashboard, and VBA modules.
* `Supply_Chain_Case_Study_Documentation.pdf` — Executive analytical report and methodology breakdown.
* `Supply_Chain_Executive_Dashboard.pdf` — One-page landscape PDF export generated via the dashboard's VBA macro.
* `supply_chain_dashboard.png` — High-resolution dashboard preview.
* `supply_chain_demo.gif` — Live walkthrough of dynamic slicers and VBA macro controls.
