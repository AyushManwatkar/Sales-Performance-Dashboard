
-- create_tables.sql
-- SQL DDL for Sales Performance Dashboard (Postgres-compatible)
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name TEXT,
    category TEXT,
    unit_price NUMERIC(10,2),
    cost NUMERIC(10,2)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name TEXT,
    last_name TEXT,
    email TEXT,
    city TEXT,
    state TEXT
);

CREATE TABLE stores (
    store_id INT PRIMARY KEY,
    store_name TEXT,
    region TEXT
);

CREATE TABLE date_dim (
    date_id INT PRIMARY KEY,
    date DATE,
    year INT,
    month INT,
    day INT,
    weekday INT,
    month_name TEXT,
    quarter INT
);

CREATE TABLE sales (
    sales_id INT PRIMARY KEY,
    date DATE,
    product_id INT REFERENCES products(product_id),
    customer_id INT REFERENCES customers(customer_id),
    store_id INT REFERENCES stores(store_id),
    quantity INT,
    unit_price NUMERIC(10,2),
    total_sales NUMERIC(12,2),
    profit NUMERIC(12,2),
    order_source TEXT
);

-- Suggested indexes for performance
CREATE INDEX idx_sales_date ON sales(date);
CREATE INDEX idx_sales_product ON sales(product_id);
CREATE INDEX idx_sales_store ON sales(store_id);
