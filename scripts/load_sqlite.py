
"""load_sqlite.py
Simple script to load CSV sample data into a local SQLite database (sales.db).
Run: python load_sqlite.py
"""
import sqlite3, pandas as pd
from pathlib import Path

root = Path(__file__).resolve().parents[1]
db_path = root / "sample_data" / "sales.db"

# read csvs
products = pd.read_csv(root / "sample_data" / "products.csv")
customers = pd.read_csv(root / "sample_data" / "customers.csv")
stores = pd.read_csv(root / "sample_data" / "stores.csv")
date_dim = pd.read_csv(root / "sample_data" / "date_dim.csv")
sales = pd.read_csv(root / "sample_data" / "sales.csv")

conn = sqlite3.connect(db_path)
products.to_sql("products", conn, if_exists="replace", index=False)
customers.to_sql("customers", conn, if_exists="replace", index=False)
stores.to_sql("stores", conn, if_exists="replace", index=False)
date_dim.to_sql("date_dim", conn, if_exists="replace", index=False)
sales.to_sql("sales", conn, if_exists="replace", index=False)

# create indexes
cur = conn.cursor()
cur.executescript("""
CREATE INDEX IF NOT EXISTS idx_sales_date ON sales(date);
CREATE INDEX IF NOT EXISTS idx_sales_product ON sales(product_id);
CREATE INDEX IF NOT EXISTS idx_sales_store ON sales(store_id);
""")
conn.commit()
conn.close()
print(f"Loaded CSVs into SQLite database at: {db_path}")
