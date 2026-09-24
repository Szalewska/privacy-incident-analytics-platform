import sqlite3
import pandas as pd

# File paths
csv_path = "data/raw/privacy_incidents_dataset.csv"
db_path = "database/privacy_incidents.db"

# Read the generated dataset
df = pd.read_csv(csv_path)

# Standardize values before loading into staging
df["country"] = df["country"].replace({
    "USA": "United States"
})

# Connect to SQLite
connection = sqlite3.connect(db_path)

# Load data into the staging table
df.to_sql(
    "privacy_incidents_staging",
    connection,
    if_exists="replace",
    index=False
)

connection.close()

print(f"Loaded {len(df)} rows into privacy_incidents_staging.")