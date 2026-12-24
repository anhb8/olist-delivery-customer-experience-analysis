-- Check how orders are distributed across statuses
SELECT
  order_status, 
  COUNT(*) AS total_orders, 
  ROUND(COUNT(*) / SUM(COUNT(*)) OVER() * 100, 2) AS percentage_of_orders
FROM `daproject-494616.olist_data.olist_orders`
GROUP BY order_status
ORDER BY total_orders DESC;

-- Check for missing delivery dates by order status
SELECT
  order_status, 
  COUNT(*) AS total_orders, 
  COUNTIF (order_delivered_customer_date IS NULL) AS missing_actual_delivery, 
  COUNTIF (order_estimated_delivery_date IS NULL) AS missing_estimated_delivery
FROM `daproject-494616.olist_data.olist_orders`
GROUP BY order_status
ORDER BY total_orders DESC;

-- Check if delivery dates fall before the purchase date
SELECT
    COUNT(*) AS total_delivered_orders,
    COUNTIF(order_delivered_customer_date < order_purchase_timestamp) AS actual_before_purchase,
    COUNTIF(DATE(order_estimated_delivery_date) < DATE(order_purchase_timestamp)) AS estimated_before_purchase
FROM `daproject-494616.olist_data.olist_orders`
WHERE order_status = 'delivered';