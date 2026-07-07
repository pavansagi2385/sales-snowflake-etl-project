USE WAREHOUSE SALES_ETL_WH;
USE DATABASE SALES_ETL_DB;

-- 1.The below query shows monthly sales revenue.
SELECT 
    DATE_TRUNC('month', sale_date) AS sales_month,
    SUM(sale_amount) AS total_revenue
FROM ANALYTICS.FACT_SALES
GROUP BY 1
ORDER BY 1;

-- 2. The below query shows which products are generating the most revenue.

SELECT 
    p.product_name,
    p.category,
    SUM(f.quantity) AS total_quantity_sold,
    SUM(f.sale_amount) AS total_revenue
FROM ANALYTICS.FACT_SALES f
JOIN ANALYTICS.DIM_PRODUCT p
    ON f.product_id = p.product_id
GROUP BY p.product_name, p.category
ORDER BY total_revenue DESC;

-- 3.The  below query shows which region/state is generating more sales.
SELECT 
    r.region_name,
    r.state,
    SUM(f.sale_amount) AS total_revenue,
    SUM(f.quantity) AS total_quantity_sold
FROM ANALYTICS.FACT_SALES f
JOIN ANALYTICS.DIM_REGION r
    ON f.region_id = r.region_id
GROUP BY r.region_name, r.state
ORDER BY total_revenue DESC;

-- 4. The below query shows the highest-value customers.

SELECT 
    c.customer_name,
    c.city,
    c.state,
    SUM(f.sale_amount) AS total_spent
FROM ANALYTICS.FACT_SALES f
JOIN ANALYTICS.DIM_CUSTOMER c
    ON f.customer_id = c.customer_id
GROUP BY c.customer_name, c.city, c.state
ORDER BY total_spent DESC;

-- 5. The below query shows how customers are paying.

SELECT 
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(sale_amount) AS total_revenue
FROM ANALYTICS.FACT_SALES
GROUP BY payment_method
ORDER BY total_revenue DESC;

-- 6. The below query shows that which category is performing best.

SELECT 
    p.category,
    SUM(f.quantity) AS total_quantity_sold,
    SUM(f.sale_amount) AS total_revenue
FROM ANALYTICS.FACT_SALES f
JOIN ANALYTICS.DIM_PRODUCT p
    ON f.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;