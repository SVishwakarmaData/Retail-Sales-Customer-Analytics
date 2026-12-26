# Retail Sales & Customer Analytics

## Project Overview

An end-to-end retail data analytics project using Python, MySQL and Power BI to analyse sales performance, customer behaviour, product performance, and recorded returns and cancellations.

The project uses the Online Retail dataset from the UCI Machine Learning Repository.

The objective is to turn raw transactional data into meaningful business insights that can support sales and customer-retention decisions.

## Tools & Technologies

- **Python:** Data cleaning, exploration and customer segmentation.
- **Pandas:** Data manipulation and analysis.
- **MySQL:** Data storage, SQL queries and business analysis.
- **Power BI:** Interactive dashboards and visual reporting.
- **Jupyter Notebook / Google Colab:** Python development.

## Project Workflow

1. Explored and investigated the raw retail dataset using Python.
2. Cleaned transactional records and separated positive sales from negative transactions.
3. Created analytical datasets for sales, customers, products and RFM segmentation.
4. Imported the processed datasets into MySQL.
5. Performed business analysis using SQL.
6. Developed an interactive four-page Power BI dashboard.

## Dataset

**Source:** [UCI Machine Learning Repository – Online Retail](https://archive.ics.uci.edu/dataset/352/online+retail)

- Original records: 541,909
- Original columns: 8
- Dataset period: December 2010 – December 2011
- Countries represented: 38

The original dataset is not included in this repository. Download it from the source above.

## Data Cleaning & Preparation

Python was used to investigate missing values, duplicates, cancellations, negative quantities and invalid prices.

Key processing results:

| Metric | Result |
|---|---:|
| Original records | 541,909 |
| Clean sales records | 524,878 |
| Records removed from clean sales | 17,031 |
| Customer-linked sales records | 392,692 |
| Identified customers | 4,338 |
| Recorded negative transaction records | 10,624 |

Negative transactions were analysed separately rather than treated as ordinary positive sales.

## SQL Analysis

MySQL was used to perform:

- Overall business performance analysis.
- Monthly sales performance.
- Country-wise revenue analysis.
- Product performance and rankings.
- Customer value analysis.
- Customer retention analysis.
- RFM customer segmentation.
- At-risk customer analysis.
- Returns and cancellation investigation.

## Key Business Findings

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

- The United Kingdom contributed approximately 84.59% of gross sales revenue.
- The top five countries contributed approximately 94.05%.

### Customer Retention

- Repeat customers: 2,845 (65.58%).
- One-time customers: 1,493 (34.42%).
- Repeat customers contributed 93.09% of identified gross customer revenue.

### RFM Segmentation

Customer segmentation was performed using Recency, Frequency and Monetary value.

- Champions: 946 customers.
- Loyal Customers: 499 customers.
- Potential Loyalists: 481 customers.
- At Risk: 663 customers.
- Hibernating: 1,072 customers.
- Other Customers: 677 customers.

Champions contributed approximately 67.27% of total net recorded customer value.

These are analytical segments based on user-defined RFM rules, not a validated churn prediction model.

### Returns & Cancellations

- Recorded negative transaction value: -£896,812.49.
- Recorded negative transaction value relative to gross positive sales: 8.43%.

This figure includes negative transactions and cancellations. It should not be interpreted as a verified refund or product-return rate.

## Power BI Dashboard

The interactive dashboard contains four pages:

1. **Executive Sales Overview** – Revenue, orders, units, customers and monthly performance.
2. **Customer Analytics & RFM** – Customer segments, customer value and at-risk customers.
3. **Returns & Cancellation Analysis** – Negative transactions, trends and transaction investigation.
4. **Product Performance & Sales Insights** – Product revenue, sales volume and product comparisons.

## Repository Structure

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
│
├── 05_Data/
│   └── README.txt
│
└── README.md
```

## How to Reproduce

1. Download the original dataset from the UCI repository.
2. Open the Python notebook in Google Colab or Jupyter Notebook.
3. Follow the notebook's data preparation and analysis workflow.
4. Import the generated analytical datasets into MySQL.
5. Create or select the `retail_analytics` database and configure the required tables.
6. Run the SQL analysis script.
7. Open the Power BI dashboard and configure the MySQL connection to your local database.

## Project Purpose

This project demonstrates practical applications of data analytics in retail, including data preparation, SQL-based business analysis, customer segmentation and interactive business intelligence reporting.

**Project Type:** End-to-End Data Analytics  
**Domain:** Retail & E-commerce  
**Tools:** Python | Pandas | MySQL | Power BI