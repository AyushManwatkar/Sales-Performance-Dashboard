
-- docs/advanced_queries.sql
-- Example SQL queries for analytics

-- 1) Monthly sales trend
SELECT DATE_TRUNC('month', date) AS month, SUM(total_sales) AS total_sales, SUM(profit) AS total_profit
FROM sales
GROUP BY 1
ORDER BY 1;

-- 2) Top 10 products by sales
SELECT p.product_id, p.product_name, p.category, SUM(s.total_sales) AS product_sales
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY product_sales DESC
LIMIT 10;

-- 3) Sales by region and month
SELECT st.region, DATE_TRUNC('month', s.date) AS month, SUM(s.total_sales) AS sales
FROM sales s
JOIN stores st ON s.store_id = st.store_id
GROUP BY st.region, month
ORDER BY st.region, month;

-- 4) Customer LTV (simple)
SELECT s.customer_id, COUNT(DISTINCT s.sales_id) AS orders, SUM(s.total_sales) AS lifetime_sales, SUM(s.profit) AS lifetime_profit
FROM sales s
GROUP BY s.customer_id
ORDER BY lifetime_sales DESC
LIMIT 50;

-- 5) Sales vs Target (assuming a target table)
-- Replace target_table with your actual targets table
SELECT d.year, d.month, SUM(s.total_sales) AS sales, t.target_value, SUM(s.total_sales) - t.target_value AS variance
FROM sales s
JOIN date_dim d ON s.date = d.date
LEFT JOIN target_table t ON t.year = d.year AND t.month = d.month
GROUP BY d.year, d.month, t.target_value
ORDER BY d.year, d.month;
