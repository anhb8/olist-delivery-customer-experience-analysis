-- Count total rows 
SELECT 
    COUNT(*) 
FROM daproject-494616.olist_data.olist_orders;

-- Check for missing or duplicate order_id
SELECT 
    order_id 
FROM daproject-494616.olist_data.olist_orders
WHERE order_id IS NULL
GROUP BY order_id
HAVING COUNT(order_id) > 1;

-- Find orders with multiple reviews 
SELECT 
    order_id, 
    COUNT(*) AS review_count
FROM daproject-494616.olist_data.olist_order_reviews
GROUP BY order_id
HAVING review_count > 1;

-- Check if reviews for the same order have different scores
SELECT 
    order_id, 
    COUNT(DISTINCT review_score) AS distinct_score_count
FROM daproject-494616.olist_data.olist_order_reviews
GROUP BY order_id
HAVING distinct_score_count > 1;

-- Calculate the percentage of multi-review orders with conflicting scores
WITH
  review_counts AS (
    SELECT
      order_id,
      COUNT(*) AS total_reviews,
      COUNT(DISTINCT review_score) AS distinct_score_count
    FROM `daproject-494616.olist_data.olist_order_reviews`
    GROUP BY order_id
  )

SELECT 
    COUNTIF(total_reviews > 1) AS multiple_review_orders, 
    COUNTIF(distinct_score_count > 1) AS conflicting_score_orders, 
    ROUND(SAFE_DIVIDE(COUNTIF(distinct_score_count > 1), COUNTIF(total_reviews > 1)) * 100, 2) AS conflict_percentage 
FROM review_counts;

-- Check if every order has a matching customer 
SELECT 
  COUNT(*) AS total_rows,
  COUNT(DISTINCT o.order_id) AS distinct_orders,
  COUNTIF (c.customer_id IS NULL) AS unmatched_customers
FROM `daproject-494616.olist_data.olist_orders` o 
LEFT JOIN `daproject-494616.olist_data.olist_customers` c
  ON o.customer_id = c.customer_id