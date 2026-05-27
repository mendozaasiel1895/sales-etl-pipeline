SELECT
    customer,
    COUNT(*) AS total_orders,
    SUM(amount) AS total_spent,
    ROUND(AVG(amount),2) AS avg_order_value
FROM clean_sales
WHERE status = 'completed'
GROUP BY customer;

SELECT
    product,
    COUNT(*) AS total_orders,
    SUM(amount) AS total_revenue
FROM clean_sales
WHERE status = 'completed'
GROUP BY product;

SELECT
    order_date,
    SUM(amount) AS daily_sales
FROM clean_sales
WHERE status = 'completed'
GROUP BY order_date
ORDER BY order_date;