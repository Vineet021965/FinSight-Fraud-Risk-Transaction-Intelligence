# Data Dictionary

| Column | Description |
|----------|-------------|
| step | Time step (1 step = 1 hour) |
| type | Transaction type |
| amount | Transaction amount |
| nameOrig | Sender account ID |
| oldbalanceOrg | Sender balance before transaction |
| newbalanceOrig | Sender balance after transaction |
| nameDest | Receiver account ID |
| oldbalanceDest | Receiver balance before transaction |
| newbalanceDest | Receiver balance after transaction |
| isFraud | Fraud label (1 = Fraud, 0 = Genuine) |
| isFlaggedFraud | Indicates whether the system automatically flagged the transaction as suspicious |