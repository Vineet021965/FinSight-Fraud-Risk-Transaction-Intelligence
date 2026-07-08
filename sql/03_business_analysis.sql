--4. CASE WHEN
SELECT
	CASE
		WHEN amount < 10000 THEN 'Low Value'
		WHEN amount < 100000 THEN 'Medium Value'
		WHEN amount < 1000000 THEN 'High Value'
		ELSE 'Very High Value'
	END AS amount_risk_band,

	COUNT(*) AS total_transactions,
    SUM(isFraud) AS fraud_cases,

    ROUND(AVG(isFraud) * 100, 4) AS fraud_rate_pct,

    ROUND(
        SUM(CASE WHEN isFraud = 1 THEN amount ELSE 0 END),
        2
    ) AS fraudulent_transaction_value

FROM transactions

GROUP BY amount_risk_band

ORDER BY fraud_rate_pct DESC;

SELECT
    isFraud,
    isFlaggedFraud,
    COUNT(*) AS transaction_count
FROM transactions
GROUP BY isFraud, isFlaggedFraud
ORDER BY isFraud, isFlaggedFraud;

--Q5
SELECT
    CASE
        WHEN amount < 10000 THEN 'Low Value'
        WHEN amount < 100000 THEN 'Medium Value'
        WHEN amount < 1000000 THEN 'High Value'
        ELSE 'Very High Value'
    END AS amount_band,

    COUNT(*) AS total_transactions,

    SUM(isFraud) AS fraud_cases,

    ROUND(AVG(isFraud) * 100, 4) AS fraud_rate_pct,

    ROUND(
        SUM(CASE WHEN isFraud = 1 THEN amount ELSE 0 END),
        2
    ) AS fraudulent_transaction_value

FROM transactions

GROUP BY amount_band

ORDER BY fraud_rate_pct DESC;

--Q6
SELECT
    COUNT(*) AS total_fraud_cases,

    SUM(
        CASE
            WHEN isFlaggedFraud = 1 THEN 1
            ELSE 0
        END
    ) AS flagged_fraud_cases,

    ROUND(
        SUM(CASE WHEN isFlaggedFraud = 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        4
    ) AS flagging_coverage_pct

FROM transactions
WHERE isFraud = 1;

--Q7
SELECT
    (step - 1) % 24 AS hour_of_day,
    COUNT(*) AS total_transactions,
    SUM(isFraud) AS fraud_cases,
    ROUND(AVG(isFraud) * 100, 4) AS fraud_rate_pct
FROM transactions
GROUP BY hour_of_day
ORDER BY fraud_rate_pct DESC;

--Q8
SELECT
    isFraud,
    COUNT(*) AS total_transactions,

    SUM(
        CASE WHEN newbalanceOrig = 0 THEN 1 ELSE 0 END
    ) AS accounts_emptied,

    ROUND(
        AVG(CASE WHEN newbalanceOrig = 0 THEN 1.0 ELSE 0 END) * 100,
        2
    ) AS account_emptied_pct

FROM transactions
GROUP BY isFraud
ORDER BY isFraud;

--Q9
SELECT
    step,
    type,
    amount,
    nameOrig,
    nameDest
FROM transactions
WHERE isFraud = 1
ORDER BY amount DESC
LIMIT 10;