
-- ============================================================
-- RETAIL SALES & CUSTOMER ANALYTICS
-- SQL ANALYSIS PROJECT
-- Database: retail_analytics
-- Tools: MySQL 8.0
-- ============================================================

USE retail_analytics;


-- ============================================================
-- 1. DATASET AND TABLE VERIFICATION
-- ============================================================

SELECT COUNT(*) AS Total_Sales_Rows
FROM clean_sales;

SELECT COUNT(*) AS Total_Return_Records
FROM returns_cancellations;

SELECT COUNT(*) AS Total_Customers
FROM customer_net_value;

SELECT COUNT(*) AS Total_RFM_Customers
FROM customer_rfm;

SELECT COUNT(*) AS Total_Products
FROM product_sales;


-- ============================================================
-- 2. OVERALL BUSINESS PERFORMANCE KPIs
-- ============================================================

SELECT
    ROUND(SUM(Revenue), 2) AS Gross_Sales_Revenue,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    SUM(Quantity) AS Total_Units_Sold,
    COUNT(DISTINCT BINARY StockCode) AS Unique_Products,
    COUNT(DISTINCT CustomerID) AS Unique_Customers,
    ROUND(
        SUM(Revenue) / COUNT(DISTINCT InvoiceNo), 2
    ) AS Average_Order_Value
FROM clean_sales;


-- ============================================================
-- 3. STOCK CODE INVESTIGATION
-- ============================================================

SELECT
    COUNT(DISTINCT StockCode) AS Unique_Stock_Codes,
    COUNT(DISTINCT TRIM(StockCode)) AS Unique_Trimmed_Codes
FROM clean_sales;

SELECT
    COUNT(DISTINCT StockCode) AS MySQL_Default_Count,
    COUNT(DISTINCT BINARY StockCode) AS Case_Sensitive_Count
FROM clean_sales;


-- ============================================================
-- 4. MONTHLY SALES PERFORMANCE
-- ============================================================

SELECT
    YearMonth,
    ROUND(SUM(Revenue), 2) AS Monthly_Revenue,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    SUM(Quantity) AS Units_Sold
FROM clean_sales
GROUP BY YearMonth
ORDER BY YearMonth;


-- ============================================================
-- 5. COUNTRY-WISE SALES PERFORMANCE
-- ============================================================

SELECT
    Country,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    SUM(Quantity) AS Units_Sold,
    COUNT(DISTINCT CustomerID) AS Unique_Customers,
    ROUND(
        SUM(Revenue) * 100 /
        (SELECT SUM(Revenue) FROM clean_sales),
        2
    ) AS Revenue_Share_Percent
FROM clean_sales
GROUP BY Country
ORDER BY Total_Revenue DESC;


-- ============================================================
-- 6. PRODUCT PERFORMANCE ANALYSIS
-- ============================================================

-- Top 15 products by revenue

SELECT
    CAST(StockCode AS BINARY) AS Product_Code,
    Description,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    SUM(Quantity) AS Units_Sold,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM clean_sales
WHERE UPPER(TRIM(StockCode)) NOT IN ('DOT', 'POST', 'M')
GROUP BY
    CAST(StockCode AS BINARY),
    Description
ORDER BY Total_Revenue DESC
LIMIT 15;


-- Top 15 products by units sold

SELECT
    StockCode,
    Description,
    SUM(Quantity) AS Units_Sold,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM clean_sales
WHERE UPPER(TRIM(StockCode)) NOT IN ('DOT', 'POST', 'M')
GROUP BY StockCode, Description
ORDER BY Units_Sold DESC
LIMIT 15;


-- ============================================================
-- 7. CUSTOMER VALUE ANALYSIS
-- ============================================================

-- Top 15 customers by net recorded value

SELECT
    CustomerID,
    ROUND(Total_Revenue, 2) AS Gross_Revenue,
    ROUND(Return_Cancellation_Value, 2) AS Returns_Cancellations,
    ROUND(Net_Recorded_Value, 2) AS Net_Recorded_Value,
    Total_Orders,
    Total_Units,
    Customer_Type
FROM customer_net_value
ORDER BY Net_Recorded_Value DESC
LIMIT 15;


-- ============================================================
-- 8. CUSTOMER SEGMENT PERFORMANCE
-- ============================================================

SELECT
    Customer_Segment,
    Customers,
    ROUND(Total_Value, 2) AS Total_Value,
    ROUND(Average_Value, 2) AS Average_Value,
    ROUND(Average_Recency, 2) AS Avg_Recency_Days,
    ROUND(Average_Frequency, 2) AS Avg_Frequency,
    ROUND(`Customer_Share_%`, 2) AS Customer_Share,
    ROUND(`Value_Share_%`, 2) AS Value_Share
FROM customer_segment_insights
ORDER BY Total_Value DESC;


-- ============================================================
-- 9. CUSTOMER RETENTION ANALYSIS
-- ============================================================

-- One-time vs repeat customers

SELECT
    Customer_Type,
    COUNT(*) AS Total_Customers,
    SUM(Total_Orders) AS Total_Orders,
    ROUND(SUM(Total_Revenue), 2) AS Gross_Revenue,
    ROUND(AVG(Total_Revenue), 2) AS Average_Customer_Revenue
FROM customer_net_value
GROUP BY Customer_Type
ORDER BY Total_Customers DESC;


-- Revenue contribution by customer type

SELECT
    Customer_Type,
    ROUND(SUM(Total_Revenue), 2) AS Gross_Revenue,
    ROUND(
        SUM(Total_Revenue) * 100 /
        (SELECT SUM(Total_Revenue)
         FROM customer_net_value),
        2
    ) AS Revenue_Share_Percent
FROM customer_net_value
GROUP BY Customer_Type
ORDER BY Gross_Revenue DESC;


-- ============================================================
-- 10. RFM CUSTOMER ANALYSIS
-- ============================================================

-- Overall RFM segment distribution

SELECT
    Customer_Segment,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Recency), 2) AS Average_Recency,
    ROUND(AVG(Frequency), 2) AS Average_Frequency,
    ROUND(AVG(Monetary), 2) AS Average_Monetary,
    ROUND(SUM(Monetary), 2) AS Total_Monetary_Value
FROM customer_rfm
GROUP BY Customer_Segment
ORDER BY Total_Customers DESC;


-- Champions vs At Risk customers

SELECT
    Customer_Segment,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Recency), 2) AS Average_Recency,
    ROUND(AVG(Frequency), 2) AS Average_Frequency,
    ROUND(AVG(Monetary), 2) AS Average_Monetary,
    ROUND(SUM(Monetary), 2) AS Total_Monetary_Value
FROM customer_rfm
WHERE Customer_Segment IN ('Champions', 'At Risk')
GROUP BY Customer_Segment
ORDER BY Total_Monetary_Value DESC;


-- ============================================================
-- 11. AT-RISK CUSTOMER ANALYSIS
-- ============================================================

-- Top 10 At Risk customers by monetary value

SELECT
    CustomerID,
    Recency,
    Frequency,
    Monetary,
    RFM_Score,
    Customer_Segment
FROM customer_rfm
WHERE Customer_Segment = 'At Risk'
ORDER BY Monetary DESC
LIMIT 10;


-- ============================================================
-- 12. RETURNS AND CANCELLATION ANALYSIS
-- ============================================================

-- Overall recorded negative transaction value

SELECT
    COUNT(*) AS Total_Records,
    ROUND(SUM(ReturnValue), 2) AS Recorded_Negative_Value
FROM returns_cancellations
WHERE ReturnValue < 0;


-- Negative transaction values by product

SELECT
    Description,
    COUNT(ReturnValue) AS Negative_Records,
    ROUND(SUM(ReturnValue), 2) AS Total_Negative_Value
FROM returns_cancellations
WHERE ReturnValue < 0
GROUP BY StockCode, Description
ORDER BY ABS(Total_Negative_Value) DESC
LIMIT 10;


-- Negative transaction values excluding fee-like entries

SELECT
    Description,
    COUNT(ReturnValue) AS Negative_Records,
    ROUND(SUM(ReturnValue), 2) AS Total_Negative_Value
FROM returns_cancellations
WHERE ReturnValue < 0
  AND Description NOT IN (
      'AMAZON FEE',
      'Manual',
      'POSTAGE',
      'CRUK Commission',
      'Bank Charges'
  )
GROUP BY StockCode, Description
ORDER BY ABS(Total_Negative_Value) DESC
LIMIT 10;


-- ============================================================
-- 13. TRANSACTION-LEVEL INVESTIGATION
-- ============================================================

-- PAPER CRAFT, LITTLE BIRDIE investigation

SELECT
    InvoiceNo,
    Description,
    InvoiceDate,
    Quantity,
    UnitPrice,
    ReturnValue
FROM returns_cancellations
WHERE Description = 'PAPER CRAFT , LITTLE BIRDIE';


-- Largest individual negative transactions

SELECT
    InvoiceNo,
    Description,
    InvoiceDate,
    Quantity,
    ReturnValue
FROM returns_cancellations
WHERE ReturnValue < 0
ORDER BY ABS(ReturnValue) DESC
LIMIT 10;


-- AMAZON FEE investigation

SELECT
    InvoiceNo,
    Description,
    InvoiceDate,
    Quantity,
    UnitPrice,
    Revenue
FROM clean_sales
WHERE UPPER(TRIM(StockCode)) = 'AMAZONFEE';


-- C556445 cancellation investigation

SELECT
    InvoiceNo,
    Description,
    InvoiceDate,
    Quantity,
    UnitPrice,
    ReturnValue
FROM returns_cancellations
WHERE InvoiceNo = 'C556445';


-- Matching positive transaction investigation

SELECT
    InvoiceNo,
    StockCode,
    Description,
    InvoiceDate,
    Quantity,
    UnitPrice,
    Revenue
FROM clean_sales
WHERE Revenue = 38970;


-- ============================================================
-- END OF RETAIL SALES & CUSTOMER ANALYTICS SQL ANALYSIS
-- ============================================================
