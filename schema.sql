-- 1. Customers table
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(150),
    country VARCHAR(2),
    age INTEGER,
    signup_date DATE,
    marketing_opt_in BOOLEAN
);

-- 2. Products table
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    category VARCHAR(100),
    name VARCHAR(255),
    price_usd NUMERIC(10,2),
    cost_usd NUMERIC(10,2),
    margin_usd NUMERIC(10,2)
);

-- 3. Orders table
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_time TIMESTAMP,
    payment_method VARCHAR(30),
    discount_pct NUMERIC(5,2),
    subtotal_usd NUMERIC(10,2),
    total_usd NUMERIC(10,2),
    country VARCHAR(2),
    device VARCHAR(30),
    source VARCHAR(50)
);

-- 4. Sessions table
CREATE TABLE sessions (
    session_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    start_time TIMESTAMP,
    device VARCHAR(30),
    source VARCHAR(50),
    country VARCHAR(2)
);

-- 5. Order items table
CREATE TABLE order_items (
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    unit_price NUMERIC(10,2),
    quantity INTEGER,
    line_total_usd NUMERIC(10,2)
);

-- 6. Events table
CREATE TABLE events (
    event_id INTEGER PRIMARY KEY,
    session_id INTEGER NOT NULL REFERENCES sessions(session_id),
    timestamp TIMESTAMP,
    event_type VARCHAR(30),
    product_id INTEGER REFERENCES products(product_id),
    qty INTEGER,
    cart_size INTEGER,
    payment VARCHAR(30),
    discount_pct NUMERIC(5,2),
    amount_usd NUMERIC(10,2)
);

-- 7. Reviews table
CREATE TABLE reviews (
    review_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    rating SMALLINT,
    review_text TEXT,
    review_time TIMESTAMP
);


--Temporary staging table creation

CREATE TEMP TABLE events_stage (
    event_id INTEGER,
    session_id INTEGER,
    timestamp TIMESTAMP,
    event_type VARCHAR(30),
    product_id NUMERIC,
    qty INTEGER,
    cart_size INTEGER,
    payment VARCHAR(30),
    discount_pct NUMERIC(5,2),
    amount_usd NUMERIC(10,2)
);


--Table row count verification

SELECT 'customers' AS table_name, COUNT(*) AS total_rows
FROM customers

UNION ALL

SELECT 'events', COUNT(*)
FROM events

UNION ALL

SELECT 'order_items', COUNT(*)
FROM order_items

UNION ALL

SELECT 'orders', COUNT(*)
FROM orders

UNION ALL

SELECT 'products', COUNT(*)
FROM products

UNION ALL

SELECT 'reviews', COUNT(*)
FROM reviews

UNION ALL

SELECT 'sessions', COUNT(*)
FROM sessions

ORDER BY table_name;

