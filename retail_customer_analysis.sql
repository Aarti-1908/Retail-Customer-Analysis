-- Retail Customer Transaction & Response Analysis
-- Load the CSV files into these tables using MySQL Workbench or LOAD DATA.

CREATE DATABASE IF NOT EXISTS retail_customer_analysis;
USE retail_customer_analysis;

CREATE TABLE IF NOT EXISTS retail_transactions (
    customer_id VARCHAR(20),
    trans_date DATE,
    tran_amount DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS customer_response (
    customer_id VARCHAR(20) PRIMARY KEY,
    response TINYINT
);

-- 1. Total sales, transactions and customers
SELECT
    SUM(tran_amount) AS total_transaction_amount,
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_transactions;

-- 2. Monthly transaction amount
SELECT
    DATE_FORMAT(trans_date, '%Y-%m') AS month_year,
    SUM(tran_amount) AS monthly_sales
FROM retail_transactions
GROUP BY DATE_FORMAT(trans_date, '%Y-%m')
ORDER BY month_year;

-- 3. Top 10 customers by total spend
SELECT
    customer_id,
    COUNT(*) AS transaction_count,
    SUM(tran_amount) AS total_spend,
    AVG(tran_amount) AS average_transaction
FROM retail_transactions
GROUP BY customer_id
ORDER BY total_spend DESC
LIMIT 10;

-- 4. Top 10 customers by number of transactions
SELECT
    customer_id,
    COUNT(*) AS transaction_count
FROM retail_transactions
GROUP BY customer_id
ORDER BY transaction_count DESC
LIMIT 10;

-- 5. Customer response count
SELECT
    response,
    COUNT(*) AS customer_count
FROM customer_response
GROUP BY response
ORDER BY response;

-- 6. Response rate
SELECT
    ROUND(100.0 * SUM(CASE WHEN response = 1 THEN 1 ELSE 0 END) / COUNT(*), 2) AS response_rate_percent
FROM customer_response;

-- 7. Customer-level summary
SELECT
    customer_id,
    COUNT(*) AS frequency,
    SUM(tran_amount) AS monetary,
    MAX(trans_date) AS latest_transaction
FROM retail_transactions
GROUP BY customer_id
ORDER BY monetary DESC;
