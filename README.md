
<div align="center">

# 🛋️ Customer Churn & RFM Segmentation

### *Understand customers. Drive revenue.*

**From 1M+ messy retail transactions to a 3-page Power BI dashboard that shows who your best customers are, and who is quietly leaving.**

<br>

![SQL Server](https://img.shields.io/badge/SQL%20Server-T--SQL-0058A3?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![Python](https://img.shields.io/badge/Python-Pandas-FFDA1A?style=for-the-badge&logo=python&logoColor=0058A3)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-0058A3?style=for-the-badge&logo=powerbi&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-Notebook-FFDA1A?style=for-the-badge&logo=jupyter&logoColor=0058A3)
![Status](https://img.shields.io/badge/Status-Complete-2EA44F?style=for-the-badge)

<br>

<img src="images/home-page.png" alt="IKEA Customer Analytics dashboard home page" width="85%">

</div>

---

## 📌 Table of Contents

- [🎯 The Problem](#-the-problem)
- [⚡ Results at a Glance](#-results-at-a-glance)
- [🔍 Key Findings](#-key-findings)
- [🖼️ Dashboard Tour](#️-dashboard-tour)
- [🧩 Customer Segments](#-customer-segments)
- [🛠️ How It Was Built](#️-how-it-was-built)
- [🗂️ Repository Structure](#️-repository-structure)
- [🚀 Run It Yourself](#-run-it-yourself)
- [⚠️ Things to Know](#️-things-to-know)
- [📚 What I Learned](#-what-i-learned)
- [👨‍💻 Author](#-author)

---

## 🎯 The Problem

A retailer with thousands of customers usually can't answer three simple questions:

> 1. **Who are our most valuable customers?**
> 2. **Who has stopped buying, and how much money does that put at risk?**
> 3. **Where and when does our revenue come from?**

This project answers them end to end: cleaning raw transaction data in **SQL Server**, scoring every customer with **RFM analysis in Python (Pandas)**, and presenting the results in an interactive **Power BI** report with slicers for month, quarter, year, country, segment and churn status.

> **Note:** The IKEA name and colours are used for presentation only, as a themed portfolio project. This project is not affiliated with or endorsed by IKEA.

---

## ⚡ Results at a Glance

<div align="center">

| 👥 Customers | 💰 Revenue | 📉 Churned | 🏆 Champions' Revenue Share |
|:---:|:---:|:---:|:---:|
| **5,881** | **~$17.7M** | **50.9%** | **68%** from 22% of customers |

</div>

---

## 🔍 Key Findings

### 1. 🏆 A small group of Champions carries the business
**1,293 Champions (22% of customers) generate $12.1M, about 68% of all revenue.** An average Champion is worth **$9,336**, roughly **21x** an average Lost customer ($435).

### 2. 📉 Half the customer base has gone quiet
**50.9% of customers** haven't purchased in the last 90 days. This includes **446 Loyal customers (32% of that segment)**, people who used to buy regularly and have stopped.

### 3. 💸 $2.3M of revenue sits with lapsed customers
**At Risk ($1.62M) and Lost ($0.66M) customers together account for about 13% of revenue.** At Risk customers (821 of them, ~$1,978 each) are the clearest win-back target.

### 4. 🎄 Revenue is highly seasonal
**September to December brings in about 47% of revenue**, peaking in **November at $2.32M**. Q4 ($6.5M) is nearly **2x** Q1 ($3.4M).

### 5. 🇬🇧 The UK dominates
The **United Kingdom has 5,353 customers (91%) and about $14.7M (83%) of revenue**. Smaller markets like the Netherlands (22 customers) show very high spend per customer, a possible area to grow.

---

## 🖼️ Dashboard Tour

### 📊 Business Overview: Revenue view
Revenue by segment, month, quarter and year, with KPI cards and a toggle between **Revenue** and **Customer** views.

<div align="center">
<img src="images/business-overview-revenue.png" alt="Business Overview dashboard, revenue view" width="90%">
</div>

<br>

### 👥 Business Overview: Customer view
How many customers sit in each segment, and how many of them have churned.

<div align="center">
<img src="images/business-overview-customers.png" alt="Business Overview dashboard, customer view" width="90%">
</div>

<br>

### 🎯 RFM Analysis: Segment deep dive
Segment summary with average Recency, Frequency and Monetary scores, plus average customer value per segment.

<div align="center">
<img src="images/rfm-segments.png" alt="RFM Analysis dashboard, segment view" width="90%">
</div>

<br>

### 🌍 RFM Analysis: Country performance
Country-wise customers, revenue and RFM scores, with a colour-coded heatmap.

<div align="center">
<img src="images/rfm-countries.png" alt="RFM Analysis dashboard, country view" width="90%">
</div>

---

## 🧩 Customer Segments

Every customer is scored 1 to 5 on **Recency** (how recently they bought), **Frequency** (how often) and **Monetary** (how much) using quintiles, then grouped into six segments.

| Segment | Customers | % of Customers | Revenue | % of Revenue | Avg Customer Value | Avg R | Avg F | Avg M |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 🏆 **Champions** | 1,293 | 22.0% | $12,071,190 | 68.3% | $9,336 | 4.71 | 4.88 | 4.84 |
| 💙 **Loyal** | 1,414 | 24.0% | $2,728,079 | 15.4% | $1,929 | 3.48 | 4.00 | 3.90 |
| ⚠️ **At Risk** | 821 | 14.0% | $1,624,190 | 9.2% | $1,978 | 1.72 | 3.93 | 3.87 |
| 💤 **Lost** | 1,524 | 25.9% | $663,485 | 3.8% | $435 | 1.46 | 1.56 | 2.12 |
| 🌱 **New** | 442 | 7.5% | $393,028 | 2.2% | $889 | 4.43 | 1.78 | 2.47 |
| 👀 **Needs Attention** | 387 | 6.6% | $205,454 | 1.2% | $531 | 3.00 | 1.60 | 2.55 |

**How to read it:** *At Risk* customers have low Recency (1.72) but high Frequency and Monetary scores. They used to buy often and spend well, then stopped. *New* customers bought recently (4.43) but only a few times (1.78), so they're the group to convert into repeat buyers.

---

## 🛠️ How It Was Built

```mermaid
flowchart LR
    A[📄 Raw retail transactions<br/>2 years of data] --> B[🗄️ SQL Server<br/>consolidate + clean]
    B --> C[🐍 Python / Pandas<br/>RFM features + scoring]
    C --> D[🧩 6 customer segments<br/>+ 90-day churn flag]
    D --> E[📊 Power BI<br/>3-page interactive report]
```

### 1️⃣ Data cleaning in SQL Server
- Combined two years of transactions into one table with `UNION ALL`
- Standardised mixed date formats using `TRY_CONVERT`
- Removed duplicate rows using `ROW_NUMBER()`
- Result: about **1.05M clean transaction records**

### 2️⃣ RFM feature engineering in Python
- Excluded rows with missing customer IDs and non-positive quantities, leaving **800K+ customer-linked transactions**
- Calculated customer-level **Recency, Frequency and Monetary** values with Pandas
- Scored each metric from 1 to 5 using quintiles (`pd.qcut`)
- Assigned **six segments**: Champions, Loyal, At Risk, New, Needs Attention, Lost
- Flagged **churn** as no purchase in the 90 days before the snapshot date (**2011-12-10**)

### 3️⃣ Dashboard in Power BI
- **3 pages:** Home (navigation + metrics glossary), Business Overview, RFM Analysis
- **KPI cards:** Total Customers, Total Revenue, Churned %, Avg Customer Value
- **Slicers:** Month, Quarter, Year, Country, Segment, IsChurned
- **Toggles:** Revenue vs. Customer view, Segment vs. Country view

---

## 🗂️ Repository Structure

```
Churn-Analysis/
├── 📁 sql/            # SQL Server scripts: consolidation and cleaning
├── 📁 notebook/       # Jupyter notebook: RFM scoring, segments, churn flag
├── 📁 dashboard/      # Power BI report (.pbix)
├── 📁 images/         # Dashboard screenshots used in this README
└── 📄 README.md
```

---

## 🚀 Run It Yourself

1. **Clone the repository**
   ```bash
   git clone https://github.com/Nikhiilsharma/Churn-Analysis.git
   ```
2. **Clean the data:** run the scripts in `sql/` in order using SQL Server Management Studio (SSMS).
3. **Score customers:** open the notebook in `notebook/` with Jupyter and run all cells.
   ```bash
   pip install pandas numpy jupyter
   ```
4. **Explore the dashboard:** open the `.pbix` file in `dashboard/` with Power BI Desktop.

> The raw transaction data is not included in this repository. You will need to download the public dataset separately and load it into SQL Server before running the scripts.

---

## ⚠️ Things to Know

A few honest notes on how to read the numbers:

- **Churn is a snapshot, not a prediction.** A customer is "churned" if they haven't bought in the 90 days before 2011-12-10. This is a rule-based label, not a machine-learning forecast.
- **Recent buyers can't be churned by definition.** Churn percentages that fall over time on the dashboard partly reflect this, so they are not evidence that retention improved.
- **At Risk and Lost customers are all flagged churned** (821 of 821 and 1,524 of 1,524). *At Risk* here means "stopped buying but used to spend well".
- **Findings describe the data, not causes.** The dashboard shows *what* happened (for example the Q4 spike), not *why*.
- **Small markets can distort averages.** Countries with very few customers (for example EIRE or the Netherlands) can show a very high average customer value from a handful of buyers.

---

## 📚 What I Learned

- Cleaning large, messy transaction data with **T-SQL** (`UNION ALL`, `TRY_CONVERT`, `ROW_NUMBER()`)
- Turning raw transactions into customer-level features with **Pandas**
- Building and interpreting **RFM segments**, and why definitions like "churn" need careful reading
- Designing an **interactive, multi-page Power BI report** with slicers, toggles and KPI cards
- Writing findings as business takeaways, not just charts

---

## 👨‍💻 Author

<div align="center">

**Nikhil Sharma**
*Aspiring Data Analyst / Data Engineer | SQL · Python · Pandas · Power BI*

[![GitHub](https://img.shields.io/badge/GitHub-Nikhiilsharma-181717?style=for-the-badge&logo=github)](https://github.com/Nikhiilsharma)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Nikhil%20Sharma-0A66C2?style=for-the-badge&logo=linkedin)](https://www.linkedin.com/in/nikhil-sharma-5791b7371/)
[![Email](https://img.shields.io/badge/Email-nikhilksharma14%40gmail.com-D14836?style=for-the-badge&logo=gmail&logoColor=white)](mailto:nikhilksharma14@gmail.com)

⭐ *If you found this project useful, consider giving it a star!*

</div>
