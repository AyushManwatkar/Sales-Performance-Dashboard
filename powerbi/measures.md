
# DAX Measures (for Power BI)

Below are suggested DAX measures you can copy into Power BI's Modeling -> New measure.

-- Total Sales
Total Sales = SUM(sales[total_sales])

-- Total Units Sold
Total Units = SUM(sales[quantity])

-- Total Profit
Total Profit = SUM(sales[profit])

-- Average Order Value (AOV)
AOV = DIVIDE([Total Sales], DISTINCTCOUNT(sales[sales_id]))

-- Year-to-Date Sales (using date_dim[date])
YTD Sales = TOTALYTD([Total Sales], 'date_dim'[date])

-- Sales Growth YoY (Percentage)
Sales LY = CALCULATE([Total Sales], SAMEPERIODLASTYEAR('date_dim'[date]))
Sales YoY % = DIVIDE([Total Sales] - [Sales LY], [Sales LY], 0)

-- Running Total (by date)
Running Total Sales = CALCULATE([Total Sales], FILTER(ALLSELECTED('date_dim'), 'date_dim'[date] <= MAX('date_dim'[date])))

-- Sales vs Target (example, uses a target table or a hard-coded number)
Sales Target = 1000000  -- replace with your target or lookup table
Sales vs Target = [Total Sales] - [Sales Target]

-- Top N Customers (measure to rank)
Customer Sales Rank = RANKX(ALL(customers[customer_id]), [Total Sales],, DESC, Dense)

-- Margin %
Margin % = DIVIDE([Total Profit], [Total Sales], 0)
