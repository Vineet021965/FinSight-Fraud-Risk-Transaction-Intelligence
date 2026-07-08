# FinSight – Fraud Risk Transaction Intelligence


## Executive Summary

FinSight is a fraud risk analytics project developed to analyze over 6.3 million financial transactions from the PaySim dataset. The objective was to identify fraud patterns, evaluate the effectiveness of the existing fraud detection mechanism, and provide actionable recommendations to improve fraud prevention.

The project combines Python for exploratory data analysis, PostgreSQL for business-oriented SQL analysis, and Power BI for executive dashboarding. The findings reveal that although fraud represents only 0.13% of all transactions, it results in more than 12 billion in fraudulent transaction value, highlighting fraud as a low-frequency but high-impact business risk.


## Business Problem

Digital payment platforms process millions of transactions, making manual fraud monitoring impractical. Fraudulent transactions may represent only a small proportion of total transaction volume while still creating significant financial exposure.

The objective of FinSight is to support the Head of Risk and fraud investigation teams by answering the following business questions:

- How significant is fraud in terms of frequency and transaction value?
- Which transaction types carry the highest fraud risk and financial exposure?
- Are fraudulent transactions associated with higher transaction amounts?
- Which transaction-value segments require greater monitoring?
- How effective is the existing fraud-flagging mechanism at identifying confirmed fraud?
- Are temporal patterns associated with elevated fraud risk?
- Can sender balance behavior provide useful indicators for fraud monitoring?

The analysis aims to translate these findings into actionable recommendations for risk prioritization, transaction monitoring, and fraud-control improvement.

## Dataset Overview

The project uses the PaySim synthetic financial transaction dataset, which simulates mobile money transactions and fraudulent behavior.

### Dataset Summary

- Total Transactions: 6,362,620
- Confirmed Fraud Cases: 8,213
- Overall Fraud Rate: 0.1291%
- Transaction Types: PAYMENT, TRANSFER, CASH_OUT, CASH_IN, and DEBIT
- Total Fraudulent Transaction Value: approximately 12.06 billion

The dataset contains transaction-level information including transaction type, amount, sender and recipient balances, simulated time steps, confirmed fraud labels, and system-generated fraud flags.

Initial data-quality checks identified no missing values or duplicate records. The dataset is highly imbalanced, with fraudulent transactions representing approximately 0.13% of all transactions.

## Methodology

The project followed an end-to-end data analytics workflow consisting of data understanding, exploratory analysis, SQL-based business analysis, and executive dashboard development.

### 1. Data Understanding and Exploratory Analysis

Python and Pandas were used to inspect the dataset structure, validate data quality, and understand transaction characteristics.

The analysis included:

- Dataset shape, column structure, and data-type inspection.
- Missing-value and duplicate-record checks.
- Transaction distribution analysis.
- Fraud frequency and overall fraud-rate calculation.
- Fraud-rate comparison across transaction types.
- Fraudulent transaction value analysis.
- Comparison of average and median transaction amounts between genuine and fraudulent transactions.
- Exploratory visualizations to identify important fraud patterns.

### 2. SQL Business Analysis

The transaction data was imported into PostgreSQL to answer business-focused fraud-risk questions using SQL.

The analysis included:

- Transaction volume and fraud KPI calculations.
- Fraud-rate and financial-exposure analysis by transaction type.
- Transaction-value risk segmentation using CASE WHEN.
- Evaluation of the existing fraud-flagging mechanism.
- Simulated hour-of-day fraud analysis.
- Sender account-depletion analysis.
- Sender balance-inconsistency analysis.
- Identification of the largest fraudulent transactions.
- Risk summarization using Common Table Expressions (CTEs).
- Ranking fraudulent transactions using SQL window functions.

### 3. Executive Dashboard Development

Power BI was used to develop an interactive Executive Fraud Risk Overview dashboard.

The dashboard includes:

- Total Transactions.
- Confirmed Fraud Cases.
- Overall Fraud Rate.
- Total Fraudulent Transaction Value.
- Fraud-Flagging Coverage.
- Fraud Rate by Transaction Type.
- Fraud Rate by Simulated Hour of Day.
- Fraudulent Transaction Value by Transaction Type.
- Average Transaction Amount comparison between genuine and fraudulent transactions.
- Interactive filters for Transaction Type, Amount Risk Band, and Hour of Day.

The dashboard was designed to allow stakeholders to quickly understand fraud exposure, identify high-risk transaction segments, and evaluate the effectiveness of the existing fraud-control mechanism.

## Key Findings

### 1. Fraud Is a Low-Frequency but High-Impact Business Risk

Out of 6,362,620 transactions, 8,213 were confirmed as fraudulent, resulting in an overall fraud rate of approximately 0.1291%.

Despite the low fraud frequency, the total fraudulent transaction value exceeded 12.06 billion. This demonstrates that fraud represents significant financial exposure even when fraudulent transactions account for only a small proportion of total transaction volume.

### 2. Fraud Risk Is Concentrated in TRANSFER and CASH_OUT Transactions

Confirmed fraud cases were observed only in TRANSFER and CASH_OUT transactions.

TRANSFER transactions showed the highest fraud rate, while both TRANSFER and CASH_OUT contributed substantially to total fraudulent transaction value.

This concentration indicates that fraud-control resources should be prioritized toward these transaction types instead of applying equal monitoring intensity across all transaction categories.

### 3. Fraudulent Transactions Involve Significantly Larger Amounts

Fraudulent transactions had an average transaction amount of approximately 1.47 million compared with approximately 178 thousand for genuine transactions.

The median fraudulent transaction amount was approximately 441 thousand, compared with approximately 74.7 thousand for genuine transactions.

The substantial difference in both average and median transaction values indicates that transaction amount is an important fraud-risk indicator.

### 4. Very-High-Value Transactions Show Elevated Fraud Risk

Transaction-value segmentation showed that the Very High Value segment had the highest fraud rate among the analytical amount bands.

This suggests that transaction value can be used as a risk-prioritization feature. However, high transaction value alone should not be treated as sufficient evidence of fraud.

### 5. The Existing Fraud-Flagging Mechanism Has Extremely Low Coverage

Only 16 of the 8,213 confirmed fraudulent transactions were flagged by the existing `isFlaggedFraud` mechanism.

This represents approximately 0.19% coverage of confirmed fraud cases.

The finding indicates that relying on the existing rule-based flagging mechanism alone would leave the vast majority of confirmed fraud cases unidentified.

### 6. Fraud Risk Varies Across Simulated Hour-of-Day Buckets

The analysis identified differences in fraud rates across simulated hour-of-day buckets, with certain periods showing elevated fraud rates.

However, fraud-rate differences should be interpreted alongside transaction volume and fraud-case counts because high rates in low-volume periods may overstate operational importance.

Temporal patterns should therefore be treated as supporting fraud-risk indicators rather than standalone fraud rules.

### 7. Sender Account Depletion Is Not a Reliable Standalone Fraud Indicator

The analysis tested whether fraudulent transactions were more likely to leave the sender account with a zero balance.

Account depletion was more common among genuine transactions than fraudulent transactions.

Therefore, `newbalanceOrig = 0` should not be used as a standalone fraud-detection rule, as doing so could generate a large number of false positives.

### 8. Fraud Detection Should Use Multiple Risk Indicators

The overall analysis shows that no single transaction characteristic is sufficient for reliable fraud detection.

Transaction type, transaction amount, temporal patterns, balance behavior, and existing fraud flags provide different pieces of risk information.

An effective fraud-monitoring approach should combine multiple validated indicators rather than relying on a single threshold or rule.

## Business Recommendations

### 1. Prioritize Monitoring of TRANSFER and CASH_OUT Transactions

Fraud-monitoring resources should be concentrated on TRANSFER and CASH_OUT transactions because confirmed fraud and fraudulent transaction exposure are concentrated in these transaction types.

TRANSFER transactions should receive particularly strong attention due to their higher fraud rate.

### 2. Introduce Risk-Based Verification for High-Value Transactions

Very-high-value transactions should be subjected to stronger monitoring and additional verification when combined with other suspicious indicators.

Possible controls include step-up authentication, transaction review, temporary holds, or additional identity verification.

High transaction value should not be used as a standalone blocking rule because legitimate customers also perform high-value transactions.

### 3. Improve the Existing Fraud-Flagging Mechanism

The existing `isFlaggedFraud` mechanism covered only approximately 0.19% of confirmed fraud cases.

The organization should review the current rule-based mechanism and develop additional detection rules or analytical models that capture a broader range of fraudulent behavior.

### 4. Adopt a Multi-Factor Fraud Risk Scoring Approach

Fraud monitoring should combine multiple validated indicators, including transaction type, transaction amount, temporal patterns, and other behavioral features.

Transactions could be assigned risk scores and categorized into low-, medium-, and high-risk groups to help investigation teams prioritize cases.

### 5. Use Fraud Rate and Financial Exposure Together for Prioritization

Fraud-control decisions should not be based only on the number of fraud cases.

The organization should consider fraud rate, fraudulent transaction value, transaction volume, and potential false-positive impact when deciding where to allocate monitoring and investigation resources.

### 6. Validate Temporal Risk Patterns Before Operational Deployment

Certain simulated hour-of-day buckets showed elevated fraud rates.

Before adjusting staffing levels or introducing time-based fraud rules, the organization should validate whether these patterns remain stable across larger time periods and real transaction data.

### 7. Avoid Using Account Depletion as a Standalone Fraud Rule

Sender account depletion was more common among genuine transactions than fraudulent transactions.

Using `newbalanceOrig = 0` as a standalone detection rule could create unnecessary alerts and increase investigation workload.

The organization should validate behavioral indicators based on their ability to distinguish fraud from genuine customer activity before deploying them as fraud rules.

### 8. Establish Continuous Fraud-Monitoring and Rule-Review Processes

Fraud patterns and customer behavior can change over time.

The risk team should continuously monitor fraud KPIs, review alert performance, track false positives and missed fraud cases, and periodically update fraud-detection rules and risk thresholds.

## Limitations

- The PaySim dataset is synthetic and may not fully represent fraud behavior in real-world financial systems.
- The analysis identifies associations and patterns but does not establish causal relationships.
- The `step` variable represents simulated elapsed hours, so hour-of-day findings should not be interpreted as real customer activity patterns without further validation.
- Total fraudulent transaction value represents the value associated with confirmed fraudulent transactions and should not automatically be interpreted as actual financial loss, because recovery, reimbursement, and prevention information is unavailable.
- The analytical amount risk bands were manually defined for segmentation and should be validated before being used as operational fraud thresholds.
- The analysis evaluates the provided `isFlaggedFraud` mechanism but does not measure a complete production fraud-detection system.
- Real-world deployment would require additional information such as customer history, device data, geographic patterns, merchant information, and investigation outcomes.

## Conclusion

FinSight demonstrates how transaction data can be transformed into actionable fraud-risk intelligence using Python, PostgreSQL, and Power BI.

The analysis identified fraud as a low-frequency but financially significant risk, with exposure concentrated in specific transaction types and higher-value transactions. It also revealed that the existing rule-based flagging mechanism provides very limited coverage of confirmed fraud cases.

The findings support a targeted, multi-factor approach to fraud monitoring that combines transaction characteristics, financial exposure, temporal patterns, and validated behavioral indicators.

The project demonstrates an end-to-end data analytics workflow from exploratory data analysis and SQL-based investigation to executive dashboarding and business recommendations.