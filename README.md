# Sales Performance Dashboard - Power BI + SQL

This repository contains a complete sample project you can use to build a Sales Performance Dashboard using **Power BI** and **SQL** (SQLite sample data included).

## What is included
- `sql/create_tables.sql` - DDL for creating the schema (Postgres-compatible).
- `sample_data/` - CSV files with realistic sample data:
  - `sales.csv` - transaction-level sales (15,000 rows)
  - `products.csv`, `customers.csv`, `stores.csv`, `date_dim.csv`
- `sample_data/sales.db` - (generated if you run loader) SQLite database file path described in scripts.
- `scripts/load_sqlite.py` - Python script to load CSVs into `sample_data/sales.db` (SQLite).
- `powerbi/measures.md` - Ready-to-copy DAX measures for the report.
- `powerbi/PowerBI_instructions.md` - Step-by-step guide to build the report in Power BI Desktop.
- `docs/` - Additional guidance and advanced SQL queries.

## Quick start
1. Download and unzip the repository.
2. Inspect CSVs in `sample_data/` or run the loader to create a local SQLite DB:
   ```bash
   python scripts/load_sqlite.py
   ```
3. Open Power BI Desktop and follow instructions in `powerbi/PowerBI_instructions.md`.
4. Create the DAX measures from `powerbi/measures.md` and build visuals.

## Advanced: Example SQL queries
See `docs/advanced_queries.sql` for examples to compute monthly trends, cohort analysis, top N customers and sales vs target calculations.

