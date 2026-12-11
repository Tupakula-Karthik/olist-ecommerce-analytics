-- =====================================================================
-- Olist E-Commerce Analytics: Snowflake SQL
-- Dataset: Brazilian E-Commerce Public Dataset by Olist (Kaggle)
-- =====================================================================


-- ---------------------------------------------------------------------
-- 1. SETUP
-- ---------------------------------------------------------------------
CREATE DATABASE olist_db;
CREATE SCHEMA olist_db.raw;
CREATE WAREHOUSE olist_wh WAREHOUSE_SIZE = 'XSMALL' AUTO_SUSPEND = 60;
USE WAREHOUSE olist_wh;
USE SCHEMA olist_db.raw;

-- The 9 CSV files were loaded into olist_db.raw with the Snowsight
-- "Load files into a table" wizard, one file per table:
-- ORDERS, CUSTOMERS, ORDER_ITEMS, PAYMENTS, REVIEWS, PRODUCTS,
-- SELLERS, GEOLOCATION, CATEGORY_TRANSLATION


-- ---------------------------------------------------------------------
-- 2. FIX: header row loaded as data (only needed if a table has
--    columns named C1, C2... and the first row holds the headers).
--    This was needed for CATEGORY_TRANSLATION.
-- ---------------------------------------------------------------------
CREATE OR REPLACE TABLE olist_db.raw.category_translation AS
SELECT c1 AS product_category_name,
       c2 AS product_category_name_english
FROM olist_db.raw.category_translation
WHERE c1 <> 'product_category_name';


-- ---------------------------------------------------------------------
-- 3. DATA CHECK: row counts
--    Expected: orders 99,441 | customers 99,441 |
--              order_items 112,650 | reviews 99,224
-- ---------------------------------------------------------------------
SELECT 'orders' AS tbl, COUNT(*) AS n FROM olist_db.raw.orders
UNION ALL SELECT 'customers',   COUNT(*) FROM olist_db.raw.customers
UNION ALL SELECT 'order_items', COUNT(*) FROM olist_db.raw.order_items
UNION ALL SELECT 'reviews',     COUNT(*) FROM olist_db.raw.reviews;


-- ---------------------------------------------------------------------
-- 4. ANALYSIS
-- ---------------------------------------------------------------------
USE SCHEMA olist_db.raw;

-- Q1. Do late deliveries lead to worse reviews?
-- Result: On time = 4.29 avg score (88,653 orders), Late = 2.57 (7,700)
SELECT
  CASE WHEN o.order_delivered_customer_date <= o.order_estimated_delivery_date
       THEN 'On time' ELSE 'Late' END AS delivery_status,
  COUNT(*) AS orders,
  ROUND(AVG(TRY_TO_NUMBER(r.review_score)), 2) AS avg_review_score
FROM orders o
JOIN reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY 1;


-- Q2. Which product categories earn the most revenue? (top 10)
SELECT
  t.product_category_name_english AS category,
  COUNT(DISTINCT oi.order_id) AS orders,
  ROUND(SUM(oi.price), 0) AS revenue
FROM olist_db.raw.order_items oi
JOIN olist_db.raw.products p ON oi.product_id = p.product_id
JOIN olist_db.raw.category_translation t
  ON p.product_category_name = t.product_category_name
GROUP BY 1
ORDER BY revenue DESC
LIMIT 10;


-- Q3. How have monthly sales changed over time?
SELECT
  DATE_TRUNC('month', o.order_purchase_timestamp) AS month,
  COUNT(DISTINCT o.order_id) AS orders,
  ROUND(SUM(oi.price), 0) AS revenue
FROM olist_db.raw.orders o
JOIN olist_db.raw.order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY 1
ORDER BY 1;


-- Q4. Which states have the highest late-delivery rate?
-- (states with more than 500 delivered orders)
SELECT
  c.customer_state AS state,
  COUNT(*) AS orders,
  ROUND(100 * AVG(CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
                       THEN 1 ELSE 0 END), 1) AS late_pct
FROM olist_db.raw.orders o
JOIN olist_db.raw.customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY 1
HAVING COUNT(*) > 500
ORDER BY late_pct DESC
LIMIT 10;


-- ---------------------------------------------------------------------
-- 5. UTILITY: connection details for Power BI
-- ---------------------------------------------------------------------
SELECT CURRENT_USER() AS username,
       CURRENT_WAREHOUSE() AS warehouse,
       LOWER(CURRENT_ORGANIZATION_NAME() || '-' || CURRENT_ACCOUNT_NAME())
         || '.snowflakecomputing.com' AS server;
