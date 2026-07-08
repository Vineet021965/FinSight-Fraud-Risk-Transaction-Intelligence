import matplotlib.pyplot as plt


def plot_transaction_distribution(df):
    """Plot transaction volume by transaction type."""

    counts = df["type"].value_counts()

    plt.figure(figsize=(8, 5))
    counts.plot(kind="bar")

    plt.title("Transaction Distribution by Type")
    plt.xlabel("Transaction Type")
    plt.ylabel("Number of Transactions")
    plt.xticks(rotation=0)

    plt.tight_layout()
    plt.show()


def plot_fraud_rate_by_type(df):
    """Plot fraud rate by transaction type."""

    fraud_rate = (
        df.groupby("type")["isFraud"]
        .mean()
        .mul(100)
        .sort_values(ascending=False)
    )

    plt.figure(figsize=(8, 5))
    fraud_rate.plot(kind="bar")

    plt.title("Fraud Rate by Transaction Type")
    plt.xlabel("Transaction Type")
    plt.ylabel("Fraud Rate (%)")
    plt.xticks(rotation=0)

    plt.tight_layout()
    plt.show()


def plot_average_amount_comparison(df):
    """Compare average transaction amount for fraud and genuine transactions."""

    average_amount = df.groupby("isFraud")["amount"].mean()

    plt.figure(figsize=(6, 5))
    average_amount.plot(kind="bar")

    plt.title("Average Transaction Amount: Fraud vs Genuine")
    plt.xlabel("Transaction Class (0 = Genuine, 1 = Fraud)")
    plt.ylabel("Average Transaction Amount")
    plt.xticks(rotation=0)

    plt.tight_layout()
    plt.show()


def plot_fraud_cases_by_hour(df):
    """Plot confirmed fraud cases by simulated hour of day."""

    fraud_df = df[df["isFraud"] == 1].copy()
    fraud_df["hour_of_day"] = (fraud_df["step"] - 1) % 24

    fraud_cases = fraud_df.groupby("hour_of_day").size()

    plt.figure(figsize=(9, 5))
    fraud_cases.plot(kind="line", marker="o")

    plt.title("Fraud Cases by Simulated Hour of Day")
    plt.xlabel("Hour of Day")
    plt.ylabel("Fraud Cases")

    plt.tight_layout()
    plt.show()