SALES ETL PIPELINE

A simple end-to-end data pipeline using Python + PostgreSQL to transform
raw sales data into business insights.

------------------------------------------------------------------------

Overview

This project demonstrates a complete ETL workflow:

-   Extract data from CSV
-   Load into PostgreSQL
-   Transform using SQL
-   Generate KPI-based insights

------------------------------------------------------------------------

Architecture

CSV (Raw Data) 
    ↓ 
Python (ETL Script) 
    ↓
PostgreSQL (Raw Layer) 
    ↓ 
SQL Transformations (Clean Layer) 
    ↓ 
KPI Tables (Analytics Layer)

------------------------------------------------------------------------

Tech Stack

-   Python (pandas, SQLAlchemy)
-   PostgreSQL
-   SQL (SELECT, GROUP BY, ORDER BY, Window Functions)
-   VS Code

------------------------------------------------------------------------

Data Layers

- Raw Layer Raw ingestion from CSV Table: raw_sales

- Clean Layer Data cleaning & NULL handling Table: clean_sales

- Analytics Layer Business-ready insights Tables: customer_kpi,
product_kpi

------------------------------------------------------------------------

Key Insights

-   Top customers by total spending
-   Best-performing products
-   Customer purchasing behavior
-   Revenue-based rankings

------------------------------------------------------------------------

Data Quality Checks

-   Missing values detection
-   Duplicate order validation
-   Invalid amount filtering

------------------------------------------------------------------------

How to Run

pip install -r requirements.txt

1.  Create PostgreSQL database
2.  Run SQL scripts:
    -   create_tables.sql
    -   transformations.sql
    -   analytics.sql
    -   kpi.sql
3.  Run ETL script:

python python/load_csv.py

------------------------------------------------------------------------

Author

Asiel Mendoza | BSIT Student | Aspiring Data Engineer
