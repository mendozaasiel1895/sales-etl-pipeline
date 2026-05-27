import pandas as pd
from sqlalchemy import create_engine

# Read CSV
df = pd.read_csv('C:/Users/mendo/Desktop/Portfolio Projects/sales-etl-pipeline/data/raw_sales.csv')

# PostgreSQL connection
engine = create_engine(
    'postgresql://postgres:1895@localhost:5433/sales_etl_project'
)

# Load into PostgreSQL
df.to_sql(
    'raw_sales',
    engine,
    if_exists='append',
    index=False
)

print("CSV loaded successfully!")