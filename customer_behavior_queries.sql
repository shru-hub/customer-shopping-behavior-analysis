-- Customer Shopping Behavior Analysis
-- Author: Shruti Singh
-- Database: PostgreSQL (customer_behavior)
-- Table: customer (3,900 cleaned purchase records)

-- 1. Total row count check
SELECT COUNT(*) AS total_rows
FROM customer;

-- 2. Total revenue by gender
SELECT gender,
       SUM(purchase_amount) AS total_revenue
FROM customer
GROUP BY gender
ORDER BY total_revenue DESC;

-- 3. Express vs. Standard Shipping average spend
SELECT shipping_type,
       ROUND(AVG(purchase_amount)::numeric, 2) AS avg_spend
FROM customer
WHERE shipping_type IN ('Express', 'Standard')
GROUP BY shipping_type
ORDER BY avg_spend DESC;

-- 4. Top 5 items by average review rating
SELECT item_purchased,
       ROUND(AVG(review_rating)::numeric, 2) AS avg_rating
FROM customer
GROUP BY item_purchased
ORDER BY avg_rating DESC
LIMIT 5;

-- 5. Customer segmentation (New, Returning, Loyal)
WITH customer_type AS (
    SELECT customer_id,
           CASE
               WHEN previous_purchases = 1 THEN 'New'
               WHEN previous_purchases BETWEEN 2 AND 10 THEN 'Returning'
               ELSE 'Loyal'
           END AS segment
    FROM customer
)
SELECT segment,
       COUNT(*) AS customer_count,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_share
FROM customer_type
GROUP BY segment
ORDER BY customer_count DESC;

-- 6. Subscriber vs. non-subscriber revenue share
SELECT subscription_status,
       COUNT(*) AS total_customers,
       SUM(purchase_amount) AS total_revenue,
       ROUND(100.0 * SUM(purchase_amount) / SUM(SUM(purchase_amount)) OVER (), 2) AS revenue_share_pct
FROM customer
GROUP BY subscription_status
ORDER BY total_revenue DESC;
