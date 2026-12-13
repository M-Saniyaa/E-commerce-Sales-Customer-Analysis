-- ============================================================
-- PROJECT: E-commerce Sales & Customer Analysis Using SQL
-- DATABASE: PostgreSQL
-- TOOL: PostgreSQL 18
--
-- DESCRIPTION:
-- Analysis of e-commerce transactions, customer behavior,
-- product performance, and business metrics.
--
-- DATASET:
-- E-commerce Transactions + Clickstream
-- Note: This project uses a synthetic dataset.
--
-- ANALYSIS:
-- 12 business-focused SQL questions
--
-- SQL CONCEPTS:
-- SELECT, JOIN, GROUP BY, Subqueries, Aggregate Functions,
-- CASE, Date Functions, NULL Handling, and Filtering
-- ============================================================


-- ============================================================
-- Q1: OVERALL BUSINESS PERFORMANCE
-- Objective: Analyze key business performance metrics.
-- ============================================================

SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    ROUND(SUM(total_usd), 2) AS total_revenue,
    ROUND(AVG(total_usd), 2) AS average_order_value,
    MIN(order_time) AS first_order_date,
    MAX(order_time) AS last_order_date
FROM orders;


-- ============================================================
-- Q2: COUNTRY-WISE REVENUE ANALYSIS
-- Objective: Identify top-performing countries by revenue.
-- ============================================================

SELECT
    country,
    COUNT(*) AS total_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    ROUND(AVG(total_usd), 2) AS avg_order_value,
    ROUND(SUM(total_usd), 2) AS total_revenue
FROM orders
GROUP BY country
ORDER BY total_revenue DESC;


-- ============================================================
-- Q3: PRODUCT CATEGORY PERFORMANCE
-- Objective: Evaluate product categories based on sales.
-- ============================================================

SELECT
    products.category AS product_category,
    SUM(order_items.quantity) AS total_units_sold,
    COUNT(DISTINCT products.product_id) AS unique_products_sold,
    SUM(order_items.line_total_usd) AS total_revenue,
    AVG(order_items.unit_price) AS avg_price_per_unit
FROM products
JOIN order_items
    ON products.product_id = order_items.product_id
GROUP BY product_category;


-- ============================================================
-- Q4: PAYMENT METHOD ANALYSIS
-- Objective: Compare payment methods based on orders and revenue.
-- ============================================================

SELECT
    payment_method AS payment_method,
    COUNT(*) AS total_orders,
    ROUND(SUM(total_usd), 2) AS total_revenue,
    ROUND(AVG(total_usd), 2) AS avg_order_value,
    ROUND(
        (COUNT(*) * 100.0) /
        (SELECT COUNT(*) FROM orders),
        2
    ) AS percentage
FROM orders
GROUP BY payment_method
ORDER BY total_orders DESC;


-- ============================================================
-- Q5: DISCOUNT ANALYSIS
-- Objective: Examine the relationship between discounts,
-- order value, and revenue.
-- ============================================================

SELECT
    discount_pct AS discount_percent,
    COUNT(*) AS total_orders,
    AVG(discount_pct) AS avg_discount_pct,
    ROUND(AVG(total_usd), 2) AS avg_order_value,
    ROUND(SUM(total_usd), 2) AS total_revenue
FROM orders
GROUP BY discount_percent
ORDER BY total_revenue DESC;


-- ============================================================
-- Q6: PROFITABILITY AND GROSS PROFIT MARGIN
-- Objective: Estimate gross profit and margin across
-- different discount levels.
-- ============================================================

SELECT
    orders.discount_pct AS discount_percentage,
    COUNT(DISTINCT orders.order_id) AS total_orders,
    ROUND(
        SUM(
            order_items.line_total_usd *
            (1 - orders.discount_pct / 100.0)
        ), 2
    ) AS total_discounted_revenue,
    ROUND(
        SUM(order_items.quantity * products.cost_usd), 2
    ) AS total_product_cost,
    ROUND(
        SUM(
            order_items.line_total_usd *
            (1 - orders.discount_pct / 100.0)
        )
        -
        SUM(order_items.quantity * products.cost_usd),
        2
    ) AS estimated_gross_profit,
    ROUND(
        (
            SUM(
                order_items.line_total_usd *
                (1 - orders.discount_pct / 100.0)
            )
            -
            SUM(order_items.quantity * products.cost_usd)
        )
        /
        NULLIF(
            SUM(
                order_items.line_total_usd *
                (1 - orders.discount_pct / 100.0)
            ), 0
        ) * 100,
        2
    ) AS gross_profit_margin_pct
FROM orders
JOIN order_items
    ON orders.order_id = order_items.order_id
JOIN products
    ON order_items.product_id = products.product_id
GROUP BY orders.discount_pct
ORDER BY estimated_gross_profit DESC;


-- ============================================================
-- Q7: MONTHLY REVENUE TRENDS
-- Objective: Analyze monthly sales performance over time.
-- ============================================================

SELECT
    DATE_TRUNC('month', order_time) AS order_month,
    COUNT(*) AS total_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    ROUND(SUM(total_usd), 2) AS total_revenue,
    ROUND(AVG(total_usd), 2) AS avg_order_value
FROM orders
GROUP BY order_month
ORDER BY order_month ASC;


-- Supporting analysis: Highest revenue month

SELECT
    TO_CHAR(order_time, 'YYYY-MM') AS order_month,
    COUNT(*) AS total_orders,
    ROUND(SUM(total_usd), 2) AS total_revenue
FROM orders
GROUP BY order_month
ORDER BY total_revenue DESC
LIMIT 1;


-- Supporting analysis: Lowest revenue month

SELECT
    TO_CHAR(order_time, 'YYYY-MM') AS order_month,
    COUNT(*) AS total_orders,
    ROUND(SUM(total_usd), 2) AS total_revenue
FROM orders
GROUP BY order_month
ORDER BY total_revenue ASC
LIMIT 1;


-- ============================================================
-- Q8: SALES BY DEVICE AND TRAFFIC SOURCE
-- Objective: Evaluate sales performance across devices
-- and traffic acquisition sources.
-- ============================================================

SELECT
    device,
    source AS traffic_source,
    COUNT(*) AS total_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    ROUND(SUM(total_usd), 2) AS total_revenue,
    ROUND(AVG(total_usd), 2) AS avg_order_value
FROM orders
GROUP BY device, source
ORDER BY total_revenue DESC;


-- ============================================================
-- Q9: CUSTOMER RETENTION ANALYSIS
-- Objective: Identify one-time and repeat customers.
-- ============================================================

SELECT
    COUNT(*) AS total_unique_customers,
    COUNT(*) FILTER (
        WHERE total_orders = 1
    ) AS one_time_customers,
    COUNT(*) FILTER (
        WHERE total_orders > 1
    ) AS repeat_customers,
    ROUND(
        COUNT(*) FILTER (
            WHERE total_orders > 1
        ) * 100.0 / COUNT(*),
        2
    ) AS repeat_customer_percentage
FROM (
    SELECT
        customer_id,
        COUNT(*) AS total_orders
    FROM orders
    GROUP BY customer_id
) AS customer_orders;


-- ============================================================
-- Q10: CUSTOMER REVENUE ANALYSIS
-- Objective: Identify customers generating the highest
-- cumulative revenue during the observed period.
-- ============================================================

SELECT
    customer_id,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(total_usd), 2) AS total_revenue_generated,
    ROUND(AVG(total_usd), 2) AS avg_order_value
FROM orders
GROUP BY customer_id
ORDER BY total_revenue_generated DESC;


-- ============================================================
-- Q11: CUSTOMER SPENDING SEGMENTATION
-- Objective: Categorize customers based on their
-- cumulative spending.
-- ============================================================

SELECT
    customer_id,
    Total_orders,
    Customer_revenue as Total_revenue,
    CASE
        WHEN Customer_revenue < 276.00 
            THEN 'Low_customer_spending'
        WHEN Customer_revenue BETWEEN 276.00 and 552.00 
            THEN 'Medium_customer_spending'
        ELSE 'High_customer_spending'
    END as Spending_category
FROM(   
    SELECT
        customer_id,
        COUNT(*) as Total_orders,S
        ROUND(SUM(total_usd), 2) as Customer_revenue
    FROM orders
    GROUP BY customer_id
) as Customer_spending
ORDER BY Total_revenue DESC;

--Percentage

SELECT
    spending_category,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(DISTINCT customer_id) FROM orders),
        2
    ) AS customer_percentage
FROM (
    SELECT
        customer_id,
        CASE
            WHEN SUM(total_usd) < 276.20
                THEN 'Low_customer_spending'
            WHEN SUM(total_usd) <= 552.40
                THEN 'Medium_customer_spending'
            ELSE 'High_customer_spending'
        END AS spending_category
    FROM orders
    GROUP BY customer_id
) AS customer_segments
GROUP BY spending_category
ORDER BY total_customers DESC;


-- ============================================================
-- Q12: PRODUCT REVIEW ANALYSIS
-- Objective: Compare product categories based on
-- customer ratings and review volume.
-- ============================================================

SELECT
    products.category AS product_category,
    COUNT(reviews.review_id) AS total_reviews,
    ROUND(AVG(reviews.rating), 2) AS avg_rating
FROM products
INNER JOIN reviews
    ON products.product_id = reviews.product_id
GROUP BY product_category
ORDER BY avg_rating DESC;


-- ============================================================
-- END OF PROJECT
-- E-commerce Sales & Customer Analysis Using SQL
-- ============================================================

