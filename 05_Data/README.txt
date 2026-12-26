
RETAIL SALES & CUSTOMER ANALYTICS
DATASET INSTRUCTIONS

1. DATASET SOURCE

Dataset: Online Retail
Source: UCI Machine Learning Repository

Download:
https://archive.ics.uci.edu/dataset/352/online+retail

2. REQUIRED FILE

Download the original Excel dataset:

Online Retail.xlsx

3. FILE PLACEMENT

Place the downloaded file in the data/raw/ directory used by the Python notebook.

4. DATA PROCESSING

Open and run:

01_Retail_Data_Exploration.ipynb

The notebook performs:
- Data exploration
- Data quality checks
- Data cleaning
- Sales and returns separation
- Customer analysis
- RFM segmentation
- Analytical CSV generation

5. GENERATED DATA FILES

The notebook generates processed datasets used for MySQL analysis and Power BI reporting, including:

- clean_sales.csv
- returns_cancellations.csv
- customer_net_value.csv
- customer_rfm.csv
- customer_segment_insights.csv
- monthly_sales.csv
- country_sales.csv
- product_sales.csv

6. IMPORTANT

The original dataset and generated CSV files are not included in this GitHub repository.

Users must download the source dataset and generate the processed files themselves.

Refer to the main README.md for the complete project workflow.
