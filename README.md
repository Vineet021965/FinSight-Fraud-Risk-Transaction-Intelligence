# FinSight | Fraud Risk & Transaction Intelligence

> An end-to-end fraud analytics project analyzing **6.36M financial transactions** to identify high-risk transaction patterns, evaluate fraud-control effectiveness, and support data-driven fraud prevention decisions.

## Dashboard

![FinSight Executive Fraud Risk Dashboard](images/Executive_Fraud_Risk_Overview.png)

## Business Problem

Fraud represents only a small percentage of transactions, but it can create significant financial exposure.

FinSight was built to answer three key questions:

- Where is fraud risk concentrated?
- How effective is the existing fraud-flagging mechanism?
- What actions should the business take to improve fraud monitoring?

## Key Insights

- **0.13% fraud rate**, yet confirmed fraudulent transactions represented **12.06B in transaction value** — a low-frequency, high-impact business risk.
- Fraud was concentrated in **TRANSFER and CASH_OUT**, with **TRANSFER having the highest fraud rate**.
- Fraudulent transactions averaged **1.47M**, compared with **178K for genuine transactions**.
- The existing flagging mechanism detected only **16 of 8,213 confirmed fraud cases — 0.19% coverage**.
- Very-high-value transactions showed elevated fraud risk and should receive stronger risk-based monitoring.
- Account depletion was more common among genuine transactions, proving it should **not be used as a standalone fraud rule**.

## Business Recommendations

- Prioritize fraud monitoring for **TRANSFER and CASH_OUT transactions**.
- Apply additional verification to **high-value transactions when combined with other risk indicators**.
- Improve the existing fraud-flagging mechanism due to its extremely low coverage.
- Develop a **multi-factor fraud risk scoring approach** instead of relying on individual rules.
- Evaluate both **fraud rate and financial exposure** when allocating investigation resources.

## Tech Stack

**Python | Pandas | PostgreSQL | SQL | Power BI | DAX | Jupyter Notebook | Git**

## Project Workflow

```text
6.36M Transactions
        ↓
Python EDA & Data Validation
        ↓
PostgreSQL Business Analysis
        ↓
15 SQL Business Questions
        ↓
Power BI Executive Dashboard
        ↓
Business Recommendations
```

## Repository Structure

```text
├── notebooks/    # Python EDA
├── sql/          # Business-focused SQL analysis
├── images/       # Dashboard preview
├── reports/      # Findings and final business report
├── docs/         # Project documentation
├── dashboards/   # Power BI deliverables (PBIX excluded due to size)
├── requirements.txt
└── README.md
```

## Dataset

The project uses the **PaySim synthetic financial transaction dataset** containing **6,362,620 transactions**.

The raw dataset is excluded because of GitHub's file-size limit.

Place the dataset locally at:

```text
data/raw/paysim.csv
```

## Project Outcome

FinSight demonstrates an end-to-end data analytics workflow: analyzing a multi-million-row dataset, solving business problems with Python and SQL, building an executive Power BI dashboard, identifying weaknesses in existing fraud controls, and translating findings into actionable recommendations.

---

**Vineet Chaudhari**  
Computer Engineering Student | Aspiring Data Analyst