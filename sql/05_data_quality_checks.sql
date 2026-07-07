-- Check 1 Compare RAW and ANALYTICS tables row count.
USE WAREHOUSE SALES_ETL_WH;
USE DATABASE SALES_ETL_DB;

SELECT 'CUSTOMERS' AS table_name,
       (SELECT COUNT(*) FROM RAW.CUSTOMERS_RAW) AS raw_count,
       (SELECT COUNT(*) FROM ANALYTICS.DIM_CUSTOMER) AS analytics_count
UNION ALL
SELECT 'PRODUCTS',
       (SELECT COUNT(*) FROM RAW.PRODUCTS_RAW),
       (SELECT COUNT(*) FROM ANALYTICS.DIM_PRODUCT)
UNION ALL
SELECT 'REGIONS',
       (SELECT COUNT(*) FROM RAW.REGIONS_RAW),
       (SELECT COUNT(*) FROM ANALYTICS.DIM_REGION)
UNION ALL
SELECT 'SALES',
       (SELECT COUNT(*) FROM RAW.SALES_RAW),
       (SELECT COUNT(*) FROM ANALYTICS.FACT_SALES);

-- Check 2 Duplicate Customer ID's
SELECT 
    customer_id,
    COUNT(*) AS duplicate_count
FROM RAW.CUSTOMERS_RAW
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- Check 3 Null Customer ID's in sales.

SELECT *
FROM RAW.SALES_RAW
WHERE customer_id IS NULL;

-- Cjeck 4 Invalid sales amount
SELECT *
FROM RAW.SALES_RAW
WHERE sale_amount <= 0;

-- Check 5 Missing product match
SELECT 
    s.sale_id,
    s.product_id
FROM RAW.SALES_RAW s
LEFT JOIN RAW.PRODUCTS_RAW p
    ON s.product_id = p.product_id
WHERE p.product_id IS NULL;

-- Check 6 Missing customer match
SELECT 
    s.sale_id,
    s.customer_id
FROM RAW.SALES_RAW s
LEFT JOIN RAW.CUSTOMERS_RAW c
    ON s.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- Check 7 Missing Region match
SELECT 
    s.sale_id,
    s.region_id
FROM RAW.SALES_RAW s
LEFT JOIN RAW.REGIONS_RAW r
    ON s.region_id = r.region_id
WHERE r.region_id IS NULL;