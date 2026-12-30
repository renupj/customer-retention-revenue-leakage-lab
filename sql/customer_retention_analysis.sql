-- Customer Retention & Revenue Leakage Lab
-- MySQL 8+. Dataset is simulated; see data/DATA_DICTIONARY.md.
-- Create database, then import CSV into customer_transactions.
CREATE TABLE IF NOT EXISTS customer_transactions (
  order_id VARCHAR(20) PRIMARY KEY,
  customer_id VARCHAR(20) NOT NULL,
  order_date DATE NOT NULL,
  city VARCHAR(50),
  customer_segment VARCHAR(30),
  sales_channel VARCHAR(30),
  product_category VARCHAR(50),
  gross_order_value DECIMAL(12,2),
  discount_amount DECIMAL(12,2),
  refund_amount DECIMAL(12,2),
  order_status VARCHAR(20),
  net_revenue DECIMAL(12,2)
);

-- 1. Overall business health
SELECT COUNT(*) AS total_orders,
       COUNT(DISTINCT customer_id) AS customers,
       SUM(gross_order_value) AS gross_order_value,
       SUM(net_revenue) AS net_revenue,
       SUM(discount_amount) AS discounts,
       SUM(refund_amount) AS refunds
FROM customer_transactions;

-- 2. Repeat-purchase status among customers with a completed order
WITH customer_orders AS (
  SELECT customer_id, COUNT(*) AS completed_orders,
         SUM(net_revenue) AS customer_net_revenue,
         MAX(order_date) AS last_purchase_date
  FROM customer_transactions
  WHERE order_status = 'Completed'
  GROUP BY customer_id
)
SELECT CASE WHEN completed_orders >= 2 THEN 'Repeat' ELSE 'One-time' END AS customer_type,
       COUNT(*) AS customers,
       ROUND(AVG(customer_net_revenue),2) AS avg_customer_net_revenue
FROM customer_orders
GROUP BY customer_type;

-- 3. 60+ day inactivity proxy as of 2025-12-31 (adjust date/window for live data)
WITH last_purchase AS (
  SELECT customer_id, MAX(order_date) AS last_completed_order
  FROM customer_transactions
  WHERE order_status = 'Completed'
  GROUP BY customer_id
)
SELECT customer_id, last_completed_order,
       DATEDIFF('2025-12-31', last_completed_order) AS inactive_days
FROM last_purchase
WHERE DATEDIFF('2025-12-31', last_completed_order) > 60
ORDER BY inactive_days DESC;

-- 4. Refund and cancellation rates by category
SELECT product_category,
       COUNT(*) AS orders,
       SUM(order_status='Refunded') AS refunded_orders,
       SUM(order_status='Cancelled') AS cancelled_orders,
       ROUND(100.0*SUM(order_status='Refunded')/COUNT(*),2) AS refund_rate_pct,
       ROUND(100.0*SUM(order_status='Cancelled')/COUNT(*),2) AS cancellation_rate_pct
FROM customer_transactions
GROUP BY product_category
ORDER BY refund_rate_pct DESC;

-- 5. Discount, refund and cancelled order value indicators by channel
SELECT sales_channel,
       SUM(discount_amount) AS discount_cost,
       SUM(refund_amount) AS refunds,
       SUM(CASE WHEN order_status='Cancelled' THEN gross_order_value ELSE 0 END) AS cancelled_gross_value,
       SUM(net_revenue) AS net_revenue
FROM customer_transactions
GROUP BY sales_channel
ORDER BY refunds DESC;

-- 6. Monthly cohort: first completed purchase month and return within 90 days
WITH first_order AS (
  SELECT customer_id, MIN(order_date) AS first_purchase
  FROM customer_transactions
  WHERE order_status='Completed'
  GROUP BY customer_id
),
returns AS (
  SELECT f.customer_id, DATE_FORMAT(f.first_purchase,'%Y-%m') AS cohort_month,
         MAX(CASE WHEN t.order_status='Completed'
                   AND t.order_date > f.first_purchase
                   AND t.order_date <= DATE_ADD(f.first_purchase, INTERVAL 90 DAY)
                  THEN 1 ELSE 0 END) AS returned_90d
  FROM first_order f
  LEFT JOIN customer_transactions t ON t.customer_id=f.customer_id
  GROUP BY f.customer_id, cohort_month
)
SELECT cohort_month, COUNT(*) AS cohort_customers,
       SUM(returned_90d) AS returned_within_90d,
       ROUND(100.0*AVG(returned_90d),2) AS 90d_return_rate_pct
FROM returns
GROUP BY cohort_month
ORDER BY cohort_month;

-- 7. Revenue leakage diagnostic components; do not label as recoverable profit.
SELECT
  SUM(discount_amount) AS discounts,
  SUM(refund_amount) AS refunds,
  SUM(CASE WHEN order_status='Cancelled' THEN gross_order_value ELSE 0 END) AS cancelled_gross_value
FROM customer_transactions;
