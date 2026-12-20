-- =====================================================================
-- E-Commerce Sales Analysis (SQL) - Schema
-- Dataset: 3,200 orders | 1,250 customers | 137 products | 20 Jul - 29 Aug 2025
-- Works on PostgreSQL / MySQL 8+ / SQLite 3.25+ (window functions needed)
-- =====================================================================

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id      VARCHAR(10) PRIMARY KEY,
    customer_name    VARCHAR(100),
    customer_segment VARCHAR(10),      -- 'New' / 'Returning'
    region           VARCHAR(10),
    state            VARCHAR(50),
    city             VARCHAR(50)
);

CREATE TABLE products (
    product_id    VARCHAR(10) PRIMARY KEY,
    product_name  VARCHAR(100),
    category      VARCHAR(50),
    sub_category  VARCHAR(50),
    unit_price    NUMERIC(12,2)        -- INR, list price before discount
);

CREATE TABLE orders (
    order_id        VARCHAR(12) PRIMARY KEY,
    order_ts        TIMESTAMP,
    order_day       DATE,
    order_hour      INT,
    order_week      INT,               -- 1 = week starting 20 Jul 2025
    sale_event      VARCHAR(20),       -- 'Anniversary Sale' (9-15 Aug) / 'Regular'
    customer_id     VARCHAR(10) REFERENCES customers(customer_id),
    product_id      VARCHAR(10) REFERENCES products(product_id),
    quantity        INT,
    discount_pct    INT,
    discount_amount NUMERIC(12,2),
    net_revenue     NUMERIC(12,2),
    total_cost      NUMERIC(12,2),
    profit          NUMERIC(12,2),
    payment_method  VARCHAR(20),
    device_type     VARCHAR(20),
    delivery_days   INT,
    customer_rating INT,               -- NULL = not yet rated
    returned        VARCHAR(3)         -- 'Yes' / 'No'
);

CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_product  ON orders(product_id);
CREATE INDEX idx_orders_day      ON orders(order_day);
