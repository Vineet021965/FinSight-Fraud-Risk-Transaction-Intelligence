# Sprint 1 Findings

## Objective

Understand the dataset and identify initial fraud patterns.

---

## Key Findings

### Finding 1

The dataset contains **6,362,620** transaction records and **11** columns, making it suitable for large-scale fraud analysis.

---

### Finding 2

No missing values or duplicate records were found, indicating good data quality for analysis.

---

### Finding 3

The dataset contains five transaction types:

- PAYMENT
- TRANSFER
- CASH_OUT
- CASH_IN
- DEBIT

---

### Finding 4

Fraud represents approximately **0.13%** of all transactions, indicating a highly imbalanced dataset.

---

### Finding 5

TRANSFER transactions have the highest fraud rate.

---

### Finding 6

TRANSFER and CASH_OUT contribute the highest financial loss due to fraudulent activities.

---

## Initial Business Insights

- Fraud is concentrated within specific transaction types rather than being evenly distributed.
- Even though fraud is rare, it can result in significant financial losses because of high-value fraudulent transactions.
- Fraud prevention efforts should prioritize TRANSFER and CASH_OUT transactions.
