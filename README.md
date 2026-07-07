# Sales Analytics ETL Pipeline using Python, SQL, and Snowflake

## Project Overview

This project is a beginner-friendly Data Engineering project built using Python, SQL, and Snowflake. The goal of this project is to create an end-to-end ETL pipeline that loads raw sales data from CSV files into Snowflake, transforms the data into fact and dimension tables, and performs business analytics using SQL.

## Tools and Technologies Used

- Python
- Pandas
- Snowflake
- Snowflake Python Connector
- SQL
- VS Code
- GitHub

## Project Architecture

```text
CSV Files
   ↓
Python ETL Script
   ↓
Snowflake RAW Tables
   ↓
SQL Transformations
   ↓
Analytics Fact and Dimension Tables
   ↓
Business Analytics Queries
```

## Dataset

The project uses four CSV files:

- customers.csv
- products.csv
- regions.csv
- sales.csv

## Snowflake Objects Created

### Warehouse

- SALES_ETL_WH

### Database

- SALES_ETL_DB

### Schemas

- RAW
- ANALYTICS

### RAW Tables

- RAW.CUSTOMERS_RAW
- RAW.PRODUCTS_RAW
- RAW.REGIONS_RAW
- RAW.SALES_RAW

### Analytics Tables

- ANALYTICS.DIM_CUSTOMER
- ANALYTICS.DIM_PRODUCT
- ANALYTICS.DIM_REGION
- ANALYTICS.FACT_SALES

## ETL Process

1. Created CSV source files for customers, products, regions, and sales.
2. Created Snowflake warehouse, database, schemas, and raw tables.
3. Loaded CSV data into Snowflake using Python and Pandas.
4. Transformed raw data into clean dimension and fact tables using SQL.
5. Created analytics queries to answer business questions.
6. Added data quality checks to validate row counts, duplicates, nulls, and referential integrity.

## Business Questions Answered

- What is the total revenue by month?
- Which products generated the highest revenue?
- Which regions had the highest sales?
- Who are the best customers by revenue?
- Which payment methods are used the most?
- Which product categories perform the best?

## Data Quality Checks

The project includes checks for:

- Raw vs analytics row count comparison
- Duplicate customer IDs
- Null customer IDs in sales
- Invalid sales amount
- Missing customer references
- Missing product references
- Missing region references

## Project Folder Structure

```text
sales-snowflake-etl-project/
│
├── data/
│   ├── customers.csv
│   ├── products.csv
│   ├── regions.csv
│   └── sales.csv
│
├── python/
│   ├── test_connection.py
│   └── load_csv_to_snowflake.py
│
├── sql/
│   ├── 01_create_database_schema.sql
│   ├── 02_create_raw_tables.sql
│   ├── 03_create_final_tables.sql
│   ├── 04_analytics_queries.sql
│   └── 05_data_quality_checks.sql
│
├── requirements.txt
└── README.md
```

## How to Run the Project

1. Install required Python packages:

```bash
py -m pip install -r requirements.txt
```

2. Create Snowflake database, warehouse, schemas, and tables using the SQL scripts inside the `sql` folder.

3. Load CSV files into Snowflake:

```bash
py python/load_csv_to_snowflake.py
```

4. Run SQL transformation scripts in Snowflake.

5. Run analytics and data quality check queries.

## Final Outcome

This project demonstrates a basic end-to-end Data Engineering pipeline using Snowflake, Python, SQL, and ETL concepts. It shows how raw data can be ingested, transformed, modeled, validated, and analyzed in a cloud data warehouse.