
Power BI Dashboard - Steps to build the report (Power BI Desktop)

1. Get Data:
   - Use CSVs (sample_data/*.csv) or connect directly to SQLite (sample_data/sales.db).
   - In Power BI Desktop: Home -> Get Data -> More -> Database -> SQLite (if you installed connector) OR use 'Text/CSV' for CSV files.

2. Data Model:
   - Import tables: sales, products, customers, stores, date_dim
   - Set relationships:
       * sales[product_id] -> products[product_id]
       * sales[customer_id] -> customers[customer_id]
       * sales[store_id] -> stores[store_id]
       * DATE(sales[date]) -> date_dim[date]
   - Mark date_dim[date] as Date table (Modeling -> Mark as date table)

3. Create Measures:
   - Use the DAX measures in powerbi/measures.md. Create them in the 'Modeling' tab.

4. Suggested Visuals & Layout:
   - Page 1: Executive Summary
     * Card visuals: Total Sales, Total Profit, AOV, Margin %
     * Line chart: Sales trend by month (use date_dim[month_name] with proper sorting by month number)
     * KPI visual: Sales YoY %
     * Slicer: Year, Region, Product Category, Order Source
   - Page 2: Sales by Product & Category
     * Bar chart: Sales by Product (Top N with Top N slicer)
     * Treemap: Sales by Category
   - Page 3: Customers & Cohort
     * Table: Top 20 Customers by Sales
     * Line chart: Customer acquisition trend (if you have first-order dates)
   - Page 4: Stores & Regions
     * Map visual (use city data) or bar chart by region
     * Table: Store performance and variance vs target

5. Formatting tips:
   - Use bookmarks and buttons for navigation across report pages.
   - Use conditional formatting on tables (e.g., highlight negative Sales vs Target).
   - Add tooltips using report page tooltips for detailed drill-throughs.

6. Publish:
   - Publish to Power BI Service if you have an account, or share the PBIX file.
