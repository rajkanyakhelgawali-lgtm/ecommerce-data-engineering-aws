-- E-Commerce Data Engineering Project
-- Data cleaning and validation

USE ecommerce_db;


-- Check for invalid payment installment values
SELECT COUNT(*) AS invalid_installments
FROM payments
WHERE payment_installments <= 0;


-- Keep only valid payment records
CREATE OR REPLACE VIEW vm_payments_cleaned AS
SELECT
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value
FROM payments
WHERE payment_installments > 0
  AND payment_value >= 0;


-- Check the cleaned payment data
SELECT COUNT(*) AS cleaned_payment_rows
FROM vm_payments_cleaned;


-- Check for products with invalid dimensions
SELECT COUNT(*) AS invalid_product_dimensions
FROM products
WHERE product_weight_g <= 0
   OR product_length_cm <= 0
   OR product_height_cm <= 0
   OR product_width_cm <= 0;


-- Keep products with valid physical dimensions
CREATE OR REPLACE VIEW vm_products_cleaned AS
SELECT
    product_id,
    product_category_name,
    product_name_lenght,
    product_description_lenght,
    product_photos_qty,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm
FROM products
WHERE product_weight_g > 0
  AND product_length_cm > 0
  AND product_height_cm > 0
  AND product_width_cm > 0;


-- Check the cleaned product data
SELECT COUNT(*) AS cleaned_product_rows
FROM vm_products_cleaned;