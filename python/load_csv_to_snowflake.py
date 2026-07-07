import os
import pandas as pd
import snowflake.connector
from dotenv import load_dotenv

load_dotenv()

conn = snowflake.connector.connect(
    user=os.getenv("SNOWFLAKE_USER"),
    password=os.getenv("SNOWFLAKE_PASSWORD"),
    account=os.getenv("SNOWFLAKE_ACCOUNT"),
    warehouse=os.getenv("SNOWFLAKE_WAREHOUSE"),
    database=os.getenv("SNOWFLAKE_DATABASE"),
    schema=os.getenv("SNOWFLAKE_SCHEMA")
)

cursor = conn.cursor()

def load_csv(file_path, table_name):
    print(f"Loading {file_path} into {table_name}...")

    df = pd.read_csv(file_path)

    for _, row in df.iterrows():
        values = tuple(row)
        placeholders = ", ".join(["%s"] * len(row))

        sql = f"INSERT INTO {table_name} VALUES ({placeholders})"
        cursor.execute(sql, values)

    print(f"Loaded {len(df)} rows into {table_name}")

load_csv("data/customers.csv", "CUSTOMERS_RAW")
load_csv("data/products.csv", "PRODUCTS_RAW")
load_csv("data/regions.csv", "REGIONS_RAW")
load_csv("data/sales.csv", "SALES_RAW")

cursor.close()
conn.close()

print("All CSV files loaded successfully into Snowflake.")