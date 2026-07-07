USE WAREHOUSE SALES_ETL_WH;
USE DATABASE SALES_ETL_DB;
USE SCHEMA RAW;


CREATE OR REPLACE TABLE CUSTOMERS_RAW (
    customer_id STRING,
    customer_name STRING,
    email STRING,
    phone STRING,
    city STRING,
    state STRING,
    created_date DATE
);

CREATE OR REPLACE TABLE PRODUCTS_RAW (
    product_id STRING,
    product_name STRING,
    category STRING,
    price NUMBER(10,2),
    created_date DATE
);

CREATE OR REPLACE TABLE REGIONS_RAW (
    region_id STRING,
    region_name STRING,
    state STRING,
    country STRING
);

CREATE OR REPLACE TABLE SALES_RAW (
    sale_id STRING,
    customer_id STRING,
    product_id STRING,
    region_id STRING,
    quantity NUMBER,
    sale_amount NUMBER(10,2),
    sale_date DATE,
    payment_method STRING
);