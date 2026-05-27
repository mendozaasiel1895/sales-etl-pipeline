DROP TABLE IF EXISTS clean_sales;

CREATE TABLE clean_sales AS
SELECT
    order_id,
    customer,
    product,

    -- CLEANING STEP
    COALESCE(amount, 0) AS amount,

    status,
    order_date

FROM raw_sales;