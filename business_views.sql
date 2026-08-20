-- E-Commerce Data Engineering Project
-- Business views used for Power BI analysis

USE ecommerce_db;


-- Monthly revenue and order performance
CREATE OR REPLACE VIEW vm_monthly_revenue AS
SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS sales_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.price) AS product_revenue,
    SUM(oi.shipping_charges) AS shipping_revenue,
    SUM(oi.price + oi.shipping_charges) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m');


-- Revenue by product category
CREATE OR REPLACE VIEW vm_revenue_by_category AS
SELECT
    p.product_category_name AS product_category_name,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    SUM(oi.price) AS product_revenue,
    SUM(oi.shipping_charges) AS shipping_revenue,
    SUM(oi.price + oi.shipping_charges) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name;


-- Revenue by customer state
CREATE OR REPLACE VIEW vm_revenue_by_state AS
SELECT
    c.customer_state AS customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.price) AS product_revenue,
    SUM(oi.shipping_charges) AS shipping_revenue,
    SUM(oi.price + oi.shipping_charges) AS total_revenue
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_state;


-- Payment analysis by payment type
CREATE OR REPLACE VIEW vm_payment_analysis AS
SELECT
    vm_payments_cleaned.payment_type AS payment_type,
    COUNT(*) AS total_payments,
    COUNT(DISTINCT vm_payments_cleaned.order_id) AS unique_orders,
    SUM(vm_payments_cleaned.payment_value) AS total_payment_value,
    AVG(vm_payments_cleaned.payment_value) AS average_payment_value
FROM vm_payments_cleaned
GROUP BY vm_payments_cleaned.payment_type;


-- Delivery performance analysis
CREATE OR REPLACE VIEW vm_delivery_analysis AS
SELECT
    orders.order_id AS order_id,
    orders.order_status AS order_status,
    TIMESTAMPDIFF(
        DAY,
        orders.order_purchase_timestamp,
        orders.order_delivered_customer_date
    ) AS delivery_days,
    (
        TO_DAYS(orders.order_delivered_customer_date)
        - TO_DAYS(orders.order_estimated_delivery_date)
    ) AS delivery_vs_estimate_days,
    CASE
        WHEN orders.order_delivered_customer_date IS NULL
            THEN 'not_delivered'
        WHEN orders.order_delivered_customer_date > orders.order_estimated_delivery_date
            THEN 'late'
        ELSE 'on_time'
    END AS delivery_status
FROM orders;