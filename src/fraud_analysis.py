import pandas as pd


def load_data(filepath):
    """Load the PaySim transaction dataset."""
    return pd.read_csv(filepath)


def inspect_dataset(df):
    """Return basic dataset information."""
    return {
        "rows": df.shape[0],
        "columns": df.shape[1],
        "duplicate_rows": int(df.duplicated().sum()),
        "missing_values": int(df.isnull().sum().sum())
    }


def missing_values_by_column(df):
    """Return missing-value counts for each column."""
    return df.isnull().sum().sort_values(ascending=False)


def duplicate_count(df):
    """Return the number of duplicate transactions."""
    return int(df.duplicated().sum())


def validate_required_columns(df):
    """Check whether required PaySim columns exist."""

    required_columns = {
        "step",
        "type",
        "amount",
        "isFraud",
        "isFlaggedFraud"
    }

    missing_columns = required_columns - set(df.columns)

    return {
        "is_valid": len(missing_columns) == 0,
        "missing_columns": sorted(missing_columns)
    }