
# Retail Sales & Customer Analytics

An end-to-end data analytics project using **Python, MySQL and Power BI** to analyse retail sales performance, customer behaviour, product performance, and recorded returns and cancellations.

**Project Domain:** Retail & E-commerce  
**Project Type:** End-to-End Data Analytics  
**Tools:** Python | Pandas | MySQL | Power BI

---

## 1. Project Overview

This project explores transactional retail data to identify business trends, understand customer purchasing behaviour, evaluate product performance and investigate negative transactions.

The objective is to transform raw retail data into meaningful business insights through data cleaning, SQL analysis, customer segmentation and interactive dashboards.

The project uses the **Online Retail dataset** from the UCI Machine Learning Repository.

## 2. Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data exploration and cleaning |
| Pandas | Data manipulation and analysis |
| MySQL | Data storage and SQL analysis |
| Power BI | Interactive dashboards and visualisation |
| Jupyter Notebook / Google Colab | Python development |

## 3. Project Workflow

1. Explored the original retail dataset using Python.
2. Investigated missing values, duplicates, cancellations and invalid transactions.
3. Cleaned sales records and separated negative transactions.
4. Prepared analytical datasets for customers, products, sales and RFM segmentation.
5. Imported the prepared datasets into MySQL.
6. Performed business analysis using SQL queries.
7. Developed a four-page interactive Power BI dashboard.
8. Reviewed dashboard KPIs against the underlying analytical results.

## 4. Dataset

**Source:** [UCI Machine Learning Repository – Online Retail](https://archive.ics.uci.edu/dataset/352/online+retail)

| Dataset Information | Details |
|---|---|
| Original records | 541,909 |
| Original columns | 8 |
| Time period | December 2010 – December 2011 |
| Countries represented | 38 |
| File format | Excel (.xlsx) |

The original dataset is not included in this repository. Refer to `05_Data/README.txt` for download and setup instructions.

## 5. Data Cleaning & Preparation

Python was used to investigate and prepare the transactional data.

Key data-quality checks included:

- Missing customer IDs and product descriptions.
- Duplicate records.
- Negative and zero quantities.
- Invalid unit prices.
- Cancellation invoices.
- Negative transactions.

### Data Preparation Results

| Metric | Result |
|---|---:|
| Original records | 541,909 |
| Clean sales records | 524,878 |
| Records excluded from clean sales | 17,031 |
| Customer-linked sales records | 392,692 |
| Identified customers | 4,338 |
| Recorded negative transaction records | 10,624 |

Negative transactions were analysed separately rather than included as ordinary positive sales.

## 6. SQL Analysis

MySQL was used to perform business-focused analysis, including:

- Overall business performance and KPI analysis.
- Monthly sales performance.
- Country-wise revenue analysis.
- Product performance and rankings.
- Customer value analysis.
- Customer retention analysis.
- RFM customer segmentation.
- At-risk customer analysis.
- Returns and cancellation investigation.
- Transaction-level anomaly investigation.

The complete SQL analysis is available in [`02_SQL_Analysis/SQL_Analysis.sql`](02_SQL_Analysis/SQL_Analysis.sql).

## 7. Key Business Findings

### Sales Performance

| KPI | Result |
|---|---:|
| Gross positive sales revenue | £10,642,110.80 |
| Total orders | 19,960 |
| Units sold | 5,572,420 |
| Identified customers | 4,338 |
| Average order value | £533.17 |
| Unique products | 3,922 |

### Geographic Performance

- The United Kingdom contributed approximately **84.59%** of gross sales revenue.
- The top five countries contributed approximately **94.05%** of gross sales revenue.
- The business's recorded sales were heavily concentrated in the UK market.

### Customer Retention

| Customer Type | Customers | Share |
|---|---:|---:|
| Repeat customers | 2,845 | 65.58% |
| One-time customers | 1,493 | 34.42% |

Repeat customers contributed approximately **93.09%** of identified gross customer revenue.

### RFM Customer Segmentation

Customers were segmented using Recency, Frequency and Monetary value.

| Customer Segment | Customers |
|---|---:|
| Champions | 946 |
| Loyal Customers | 499 |
| Potential Loyalists | 481 |
| At Risk | 663 |
| Hibernating | 1,072 |
| Other Customers | 677 |

**Key insight:** Champions contributed approximately 67.27% of total net recorded customer value.

These are analytical segments based on user-defined RFM rules, not a validated churn prediction model.

### Returns & Cancellations

| Metric | Result |
|---|---:|
| Recorded negative transaction value | -£896,812.49 |
| Recorded negative transaction records | 10,624 |
| Negative transaction value relative to gross positive sales | 8.43% |

The negative transaction value includes negative quantities and cancellation-related records. It should not be interpreted as a verified refund or product-return rate.

## 8. Power BI Dashboard

The project includes a four-page interactive Power BI dashboard.

### Page 1 — Executive Sales Overview

Analyses overall business performance through revenue, orders, units sold, customers, average order value and monthly sales trends.

![Executive Sales Overview](04_Dashboard_Screenshots/01_Executive_Sales_Overview.png)

### Page 2 — Customer Analytics & RFM

Examines customer segments, customer value, purchasing behaviour and at-risk customers.

![Customer Analytics and RFM](04_Dashboard_Screenshots/02_Customer_Analytics_RFM.png)

### Page 3 — Returns & Cancellation Analysis

Investigates negative transactions, recorded transaction values, country-level patterns and transaction details.

![Returns and Cancellation Analysis](04_Dashboard_Screenshots/03_Returns_Cancellation_Analysis.png)

### Page 4 — Product Performance & Sales Insights

Compares product revenue, sales volume and product-level performance using interactive visuals and product filtering.

![Product Performance and Sales Insights](04_Dashboard_Screenshots/04_Product_Performance.png)

## 9. Repository Structure

```text
Retail-Sales-Customer-Analytics/
│
├── 01_Python_Analysis/
│   └── 01_Retail_Data_Exploration.ipynb
│
├── 02_SQL_Analysis/
│   └── SQL_Analysis.sql
│
├── 03_PowerBI_Dashboard/
│   └── Retail_Sales_Customer_Analytics.pbix
│
├── 04_Dashboard_Screenshots/
│   ├── 01_Executive_Sales_Overview.png
│   ├── 02_Customer_Analytics_RFM.png
│   ├── 03_Returns_Cancellation_Analysis.png
│   └── 04_Product_Performance.png
│
├── 05_Data/
│   └── README.txt
│
└── README.md
```

## 10. How to Reproduce the Project

1. Download the original Online Retail dataset from the [UCI repository](https://archive.ics.uci.edu/dataset/352/online+retail).
2. Follow the instructions in `05_Data/README.txt`.
3. Open `01_Retail_Data_Exploration.ipynb` in Google Colab or Jupyter Notebook.
4. Follow the notebook to perform data exploration, cleaning and preparation.
5. Import the generated analytical datasets into MySQL.
6. Create or select the `retail_analytics` database and configure the required tables.
7. Run `SQL_Analysis.sql` in MySQL Workbench.
8. Open the Power BI file and configure its MySQL connection to your local database.

## 11. Project Deliverables

| Deliverable | File |
|---|---|
| Python analysis | `01_Retail_Data_Exploration.ipynb` |
| SQL analysis | `SQL_Analysis.sql` |
| Power BI dashboard | `Retail_Sales_Customer_Analytics.pbix` |
| Dashboard previews | Four PNG screenshots |
| Project documentation | `README.md` |

## 12. Project Purpose

This project demonstrates practical data analytics skills across the complete analytical workflow, from raw data exploration and preparation to SQL-based business analysis and interactive business intelligence reporting.

It focuses on translating transactional data into insights that can support business performance evaluation, customer analysis and product-level decision-making.
