USE WAREHOUSE SALES_ETL_WH;
USE DATABASE SALES_ETL_DB;

CREATE OR REPLACE TABLE ANALYTICS.DIM_CUSTOMER AS
SELECT DISTINCT
    customer_id,
    INITCAP(customer_name) AS customer_name,
    LOWER(email) AS email,
    phone,
    INITCAP(city) AS city,
    UPPER(state) AS state,
    created_date
FROM RAW.CUSTOMERS_RAW
WHERE customer_id IS NOT NULL;

CREATE OR REPLACE TABLE ANALYTICS.DIM_PRODUCT AS
SELECT DISTINCT
    product_id,
    INITCAP(product_name) AS product_name,
    INITCAP(category) AS category,
    price,
    created_date
FROM RAW.PRODUCTS_RAW
WHERE product_id IS NOT NULL;

CREATE OR REPLACE TABLE ANALYTICS.DIM_REGION AS
SELECT DISTINCT
    region_id,
    INITCAP(region_name) AS region_name,
    UPPER(state) AS state,
    UPPER(country) AS country
FROM RAW.REGIONS_RAW
WHERE region_id IS NOT NULL;

CREATE OR REPLACE TABLE ANALYTICS.FACT_SALES AS
SELECT
    sale_id,
    customer_id,
    product_id,
    region_id,
    quantity,
    sale_amount,
    sale_date,
    payment_method,
    sale_amount / NULLIF(quantity, 0) AS unit_price
FROM RAW.SALES_RAW
WHERE sale_id IS NOT NULL
  AND quantity > 0
  AND sale_amount > 0;