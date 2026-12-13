<div align="center">IKEA Customer Analytics
Retail Customer Segmentation · RFM Analysis · Churn & Revenue Insights
<p>
  <img src="https://img.shields.io/badge/SQL%20Server-Data%20Preparation-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white" alt="SQL Server" />
  <img src="https://img.shields.io/badge/Python-Pandas-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python and Pandas" />
  <img src="https://img.shields.io/badge/Power%20BI-Interactive%20Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black" alt="Power BI" />
  <img src="https://img.shields.io/badge/Jupyter-Notebook-F37626?style=for-the-badge&logo=jupyter&logoColor=white" alt="Jupyter" />
</p>Turning retail transaction data into customer-level insights.
</div>Project at a glance
This project builds a retail customer analytics workflow, starting with SQL-based data preparation and ending with an interactive Power BI report. Python is used to calculate Recency, Frequency, and Monetary (RFM) metrics, assign customer scores, and create customer segments that can be explored in the dashboard.

The report is styled around IKEA's blue-and-yellow visual identity. This is an independent portfolio project; it is not affiliated with or endorsed by IKEA. The visual theme does not imply that the underlying transaction data is official IKEA data.
Dashboard preview
The Power BI report opens on a navigation page with two destinations: Business Overview and RFM Analysis. The home screen also introduces the key customer metrics used throughout the report.
<p align="center">
  <img src="images/home-page.png" alt="IKEA Customer Analytics Power BI home page" width="100%" />
</p><p align="center"><em>Power BI home page — navigation to the business overview and RFM analysis.</em></p>Report navigation
<table>
  <tr>
    <td width="50%" align="center">
      <img src="images/business-overview-navigation.png" alt="Business Overview navigation tile" width="100%" />
      <strong>Business Overview</strong><br />
      <sub>Customer and revenue performance</sub>
    </td>
    <td width="50%" align="center">
      <img src="images/rfm-analysis-navigation.png" alt="RFM Analysis navigation tile" width="100%" />
      <strong>RFM Analysis</strong><br />
      <sub>Customer behaviour and segmentation</sub>
    </td>
  </tr>
</table>Screenshot note: The images above are genuine UI assets extracted from the supplied .pbix file. The Overview and RFM report pages are built from interactive Power BI visuals; the embedded page-background assets are layout canvases, not rendered screenshots. To add full-page screenshots of those two report pages, capture them in Power BI Desktop and save them as images/business-overview.png and images/rfm-analysis.png.

Business problem
Retail businesses need to understand more than how much they sell. They also need to know who their customers are, how recently they purchased, how often they return, and how much revenue they contribute.

This project explores transaction-level data to support questions such as:
- How are customer count and revenue changing over time?
- Which customer segments contribute to the customer base and revenue?
- How do customers differ in recency, purchase frequency, and monetary value?
- Which customers are marked as churned in the prepared dataset?
- How does customer value vary across segments and countries?
The dashboard provides an interactive way to explore these questions using time, country, segment, and churn filters.
Project objectives
1. Consolidate and prepare retail transaction data for analysis.
2. Explore customer, revenue, and transaction patterns using SQL.
3. Clean and validate the data before customer-level analysis.
4. Calculate RFM metrics and scores using Python and Pandas.
5. Classify customers into meaningful RFM segments.
6. Bring the analysis into Power BI and create an interactive report.
Technology stack
Tool	How it is used
Microsoft SQL Server / SSMS	Data consolidation, exploration, and cleaning scripts
Python	Customer-level RFM calculations and feature creation
Pandas	Filtering, grouping, aggregation, quantile scoring, and merging
Jupyter Notebook	Documenting and running the RFM workflow
Microsoft Power BI	KPI cards, trends, segment comparisons, slicers, and report navigation
Excel	Intermediate dataset exported for the Power BI report


End-to-end workflow
```mermaid
flowchart TD
    A[Retail transaction source data] --> B[SQL Server]
    B --> C[Consolidation]
    C --> D[Exploration and data cleaning]
    D --> E[Cleaned transaction data]
    E --> F[Python and Pandas]
    F --> G[RFM calculation and scoring]
    G --> H[Customer segments and churn flag]
    H --> I[Export dashboard dataset]
    I --> J[Power BI]
    J --> K[Business Overview]
    J --> L[RFM Analysis]
```
1. SQL data preparation
The SQL scripts organise the transaction data before the Python analysis:
- Consolidation: bring the source data together into a consistent dataset.
- Exploration: inspect the available data and understand its structure and measures.
- Cleaning: prepare a usable transaction-level dataset for downstream analysis.
2. Python and RFM analysis
The notebook prepares customer-level features and creates the RFM scores used by the dashboard.

The documented workflow includes:
- Removing rows without a Customer_ID and excluding transactions where Quantity is not positive.
- Calculating transaction revenue as Quantity × Price.
- Grouping transactions by customer to calculate Recency, Frequency, and Monetary metrics.
- Using 10 December 2011 as the RFM snapshot date in the notebook.
- Assigning R, F, and M scores using pandas.qcut quantile bins. Recency scoring is reversed (lower recency is better), while Frequency and Monetary scores increase with the metric.
- Combining the scores into customer segments and adding the resulting customer attributes back to the transaction-level data for reporting.
3. Customer segments
The notebook uses the following segment labels:
Segment	Business interpretation
Champions	Customers with strong overall RFM characteristics
Loyal	Customers demonstrating repeat-purchase behaviour
At Risk	Previously active customers whose recency warrants attention
New	Recently acquired or newly active customers
Needs Attention	Customers who may benefit from further engagement


These are the project's segment labels. The exact score combinations and thresholds are defined by the notebook's segmentation logic and should be reviewed there before reusing the classification in another business context.

The prepared report data also contains an IsChurned field. Treat this as the project's churn classification; check the notebook for the exact rule or threshold used before interpreting it as a universal churn definition.
Power BI report pages
The .pbix file contains three report pages: Home, Overview, and RFM Analysis.
Home
- Landing page for the report.
- Navigation tiles for Business Overview and RFM Analysis.
- A small glossary introducing Churned %, Recency, Frequency, Monetary, and Customer Value.
Overview — business performance
The Overview page brings customer and revenue performance together. The report structure includes:
- KPI cards for Total Customers, Total Revenue, Churned %, and Avg Customer Value.
- Customer-count trends by month, quarter, and year.
- Revenue trends by month, quarter, and year.
- Customer and revenue comparisons across RFM segments.
- Segment-level churn comparison.
- Filters for dimensions such as time period, country, segment, and churn status.
RFM Analysis — customer behaviour
The RFM page focuses on the quality and value of the customer base. Its report visuals include:
- Customer and churn-rate trends over time.
- Customer and revenue comparisons across segments.
- Segment- and country-level customer-value comparisons.
- Summary tables containing customer count, revenue, and RFM score information, including average Recency, Frequency, and Monetary scores.
- Filters to explore the analysis by time, country, segment, and churn status.
The report's home-page navigation tiles are intended to make the two analysis areas easy to access.
Repository structure
The recovered project contains the following core files. Keep the folder names and file names consistent with the notebook and SQL scripts when setting up the project locally.
IKEA-Customer-Analytics/
│
├── 01_Data_Consolidation.sql
├── 02_Data_exploration.sql
├── 03_Data_cleaning.sql
│
├── IKEA RFM Segmentation.ipynb
├── dashboard.pbix
│
├── images/
│   ├── home-page.png
│   ├── business-overview-navigation.png
│   └── rfm-analysis-navigation.png
│
├── Retail cleaned.csv             # local data file; keep out of Git if oversized
├── EcommerceDashboardData.xlsx   # generated dataset; keep out of Git if oversized
└── README.md
The two data files are shown to explain the local workflow. For the GitHub version, it is recommended to keep large data files outside the repository and document how to obtain or generate them. The notebook exports the prepared dataset used by Power BI.
Run the project locally
Prerequisites
- Microsoft SQL Server and SQL Server Management Studio (SSMS)
- Python with Pandas
- Jupyter Notebook or Jupyter support in VS Code
- Microsoft Power BI Desktop
- The transaction dataset used by the SQL scripts and notebook
Step 1 — Prepare the data in SQL Server
1. Place the source transaction data in your local working directory.
2. Open the SQL scripts in SSMS.
3. Update any database names, table names, or file paths if your local setup differs.
4. Run the scripts in the intended order: consolidation, exploration, then cleaning.
5. Confirm that the cleaned transaction data is available for the notebook.
Step 2 — Run the RFM notebook
1. Open IKEA RFM Segmentation.ipynb in Jupyter or VS Code.
2. Make sure the notebook's input path points to your local cleaned transaction file.
3. Run the notebook cells in order.
4. Review the RFM metrics, scores, and segment assignments.
5. Generate the prepared dashboard dataset (EcommerceDashboardData.xlsx).
Step 3 — Open the Power BI report
1. Open dashboard.pbix in Power BI Desktop.
2. If Power BI requests a data source, point it to the locally generated dashboard dataset.
3. Refresh the report if required.
4. Use the Home page to navigate to Overview or RFM Analysis.
5. Apply the available slicers to explore customer and revenue patterns.
Note: Exact local file paths and SQL Server connection settings vary by machine. Update the input paths and data-source settings to match your environment.

Data and GitHub considerations
The cleaned CSV and exported Excel workbook can be large. To avoid GitHub push rejections and keep the repository lightweight, exclude those local data files from version control unless you have a suitable external hosting arrangement.

Add the following entries to .gitignore at the repository root:
Retail cleaned.csv
EcommerceDashboardData.xlsx
Keep the notebook, SQL scripts, Power BI report, README, and screenshot assets in the repository. Do not commit private or restricted customer data. If the dataset is publicly available, add its original source and licence here before publishing the project.
Key takeaways
This project demonstrates an end-to-end analytics workflow rather than a dashboard alone:
- SQL-based preparation and exploratory analysis.
- Python/Pandas data transformation and customer-level feature engineering.
- Quantile-based RFM scoring and customer segmentation.
- Power BI report design with KPIs, trend analysis, segment comparisons, and interactive filtering.
- Translation of transaction-level data into customer-focused business analysis.
Possible future improvements
- Add fully rendered screenshots of the Overview and RFM Analysis pages.
- Document the exact IsChurned business rule and segment score boundaries in the notebook and README.
- Add a reproducible requirements.txt and a small, safe sample dataset if redistribution is permitted.
- Add a short findings section with verified observations from the report rather than assumed business conclusions.
- Add a data dictionary for the input and derived columns.
<div align="center">Built as a hands-on data analytics portfolio project.

SQL · Python · Pandas · Power BI
</div>
