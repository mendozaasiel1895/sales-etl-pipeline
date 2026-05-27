--CUSTOMER KPI TABLE 

DROP TABLE IF EXISTS customer_kpi;

CREATE TABLE customer_kpi AS
SELECT
    customer,
    COUNT(*) AS total_orders,
    SUM(amount) AS total_spent,
    ROUND(AVG(amount), 2) AS avg_order_value,

    RANK() OVER(
        ORDER BY SUM(amount) DESC
    ) AS spending_rank

FROM clean_sales
WHERE status = 'completed'
GROUP BY customer;


--PRODUCT KPI TABLE

DROP TABLE IF EXISTS product_kpi;

CREATE TABLE product_kpi AS
SELECT
    product,
    COUNT(*) AS total_orders,
    ROUND(SUM(amount),2) AS total_revenue,

    RANK() OVER(
        ORDER BY SUM(amount) DESC
    ) AS product_rank

FROM clean_sales
WHERE status = 'completed'
GROUP BY product;