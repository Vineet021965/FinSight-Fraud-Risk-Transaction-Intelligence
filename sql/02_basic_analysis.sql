-- 1. View sample transactions
SELECT *
FROM transactions
LIMIT 10;

-- 2. Total number of transactions
SELECT COUNT(*) AS total_transactions
FROM transactions;

-- 3. Count transactions by type
SELECT
    type,
    COUNT(*) AS transaction_count
FROM transactions
GROUP BY type
ORDER BY transaction_count DESC;

-- 4. Count confirmed fraud cases
SELECT COUNT(*) AS fraud_cases
FROM transactions
WHERE isFraud = 1;

-- 5. Calculate overall fraud rate
SELECT
    COUNT(*) AS total_transactions,
    SUM(isFraud) AS fraud_cases,
    ROUND(AVG(isFraud) * 100, 4) AS fraud_rate_pct
FROM transactions;

--1. Fraud rate by transaction type
SELECT
    type,
    COUNT(*) AS total_transactions,
    SUM(isFraud) AS fraud_cases,
    ROUND(AVG(isFraud) * 100, 4) AS fraud_rate_pct
FROM transactions
GROUP BY type
ORDER BY fraud_rate_pct DESC;

--2. Fraudulent transaction value by type
SELECT
    type,
    COUNT(*) AS fraud_cases,
    ROUND(SUM(amount), 2) AS fraudulent_transaction_value
FROM transactions
WHERE isFraud = 1
GROUP BY type
ORDER BY fraudulent_transaction_value DESC;

--3. Average and median transaction amount: genuine vs fraud
SELECT
    isFraud,
    ROUND(AVG(amount), 2) AS avg_transaction_amount,
    ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY amount)::NUMERIC, 2)
        AS median_transaction_amount
FROM transactions
GROUP BY isFraud
ORDER BY isFraud;