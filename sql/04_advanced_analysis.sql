--Q10
WITH type_risk_summary AS (
    SELECT
        type,
        COUNT(*) AS total_transactions,
        SUM(isFraud) AS fraud_cases,
        ROUND(AVG(isFraud) * 100, 4) AS fraud_rate_pct,
        ROUND(
            SUM(CASE WHEN isFraud = 1 THEN amount ELSE 0 END),
            2
        ) AS fraudulent_transaction_value
    FROM transactions
    GROUP BY type
)

SELECT *
FROM type_risk_summary
ORDER BY fraud_rate_pct DESC;