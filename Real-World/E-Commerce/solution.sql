-- Online Retail Customer Analysis

CREATE OR REPLACE VIEW customer_orders AS
   SELECT customer_id, invoice_no, country, MIN(invoice_date) AS ordered_at,
          SUM(quantity * unit_price) AS order_value
   FROM read_csv_auto('data/online-retail.csv')
   WHERE customer_id IS NOT NULL AND quantity > 0 AND unit_price > 0
     AND invoice_no NOT LIKE 'C%'
   GROUP BY customer_id, invoice_no, country;

-- 1. How many identified customers and orders are covered?
SELECT COUNT(DISTINCT customer_id) AS customers, COUNT(*) AS orders,
       ROUND(SUM(order_value), 2) AS gross_sales_gbp,
       ROUND(AVG(order_value), 2) AS avg_order_value_gbp
FROM customer_orders;

-- 2. Which customers order most often or spend the most?
SELECT customer_id, COUNT(*) AS orders, ROUND(SUM(order_value), 2) AS spend_gbp,
       ROUND(AVG(order_value), 2) AS avg_order_value_gbp
FROM customer_orders GROUP BY customer_id ORDER BY spend_gbp DESC, customer_id LIMIT 15;

-- 3. How many days separate successive purchases for repeat customers?
WITH intervals AS (
    SELECT customer_id, ordered_at,
           LAG(ordered_at) OVER (PARTITION BY customer_id ORDER BY ordered_at, invoice_no) AS previous_order
    FROM customer_orders
)
SELECT COUNT(DISTINCT customer_id) AS repeat_customers,
       ROUND(AVG(DATE_DIFF('day', previous_order, ordered_at)), 1) AS mean_days_between_orders
FROM intervals WHERE previous_order IS NOT NULL;

-- 4. Which countries account for the most identified gross sales?
SELECT country, COUNT(*) AS orders, ROUND(SUM(order_value), 2) AS sales_gbp
FROM customer_orders GROUP BY country ORDER BY sales_gbp DESC;

-- 5. How do customers score on recency, frequency, and spend?
WITH cutoff AS (
    SELECT CAST(MAX(ordered_at) AS DATE) + 1 AS analysis_date FROM customer_orders
), customer_metrics AS (
    SELECT customer_id, CAST(MAX(ordered_at) AS DATE) AS last_order,
           COUNT(*) AS order_count, ROUND(SUM(order_value), 2) AS spend_gbp
    FROM customer_orders GROUP BY customer_id
), metrics AS (
    SELECT customer_id, DATE_DIFF('day', last_order, analysis_date) AS recency_days,
           order_count, spend_gbp FROM customer_metrics CROSS JOIN cutoff
), scores AS (
    SELECT *, CUME_DIST() OVER (ORDER BY recency_days DESC) AS recency_percentile,
           CUME_DIST() OVER (ORDER BY order_count) AS frequency_percentile,
           CUME_DIST() OVER (ORDER BY spend_gbp) AS monetary_percentile
    FROM metrics
)
SELECT customer_id, recency_days, order_count, spend_gbp,
       CAST(CEIL(5 * recency_percentile) AS INTEGER) AS recency_score,
       CAST(CEIL(5 * frequency_percentile) AS INTEGER) AS frequency_score,
       CAST(CEIL(5 * monetary_percentile) AS INTEGER) AS monetary_score
FROM scores ORDER BY spend_gbp DESC, customer_id;
