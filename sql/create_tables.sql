-- RAW TABLE (source data from CSV via Python)

DROP TABLE IF EXISTS raw_sales;

CREATE TABLE raw_sales (
    order_id INT,
    customer VARCHAR(100),
    product VARCHAR(100),
    amount NUMERIC(10,2),
    status VARCHAR(50),
    order_date DATE
);