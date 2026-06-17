SELECT * FROM project1.customer;
use project1;

-- Revenue by Gender
SELECT
    gender,
    COUNT(*) AS total_orders,
    SUM(purchase_amount) AS total_revenue,
    ROUND(AVG(purchase_amount),2) AS avg_purchase
FROM customer
GROUP BY gender;

-- High-Spending Discount Customers
SELECT *
FROM customer
WHERE discount_applied = 'Yes'
AND purchase_amount >
(
    SELECT AVG(purchase_amount)
    FROM customer
);

-- Highest Rated High-Sales Products
SELECT
    item_purchased,
    COUNT(*) AS total_sales,
    ROUND(AVG(review_rating),2) AS avg_rating,
    SUM(purchase_amount) AS revenue
FROM customer
GROUP BY item_purchased
HAVING COUNT(*) >= 20
ORDER BY avg_rating DESC, revenue DESC
LIMIT 10;

-- Shipping Type vs Spending
SELECT
    shipping_type,
    COUNT(*) AS orders_count,
    ROUND(AVG(purchase_amount),2) AS avg_spend,
    SUM(purchase_amount) AS total_revenue
FROM customer
GROUP BY shipping_type
ORDER BY total_revenue DESC;

-- Subscriber vs Non-Subscriber Revenue
SELECT
	subscription_status,
    COUNT(*) AS customers,
    ROUND(AVG(purchase_amount),2) AS avg_purchase,
    SUM(purchase_amount) AS total_revenue
FROM customer
GROUP BY subscription_status;

-- Products Most Frequently Purchased with Discounts
SELECT
    item_purchased,
    COUNT(*) AS discounted_orders
FROM customer
WHERE discount_applied = 'Yes'
GROUP BY item_purchased
ORDER BY discounted_orders DESC
LIMIT 5;

-- Customer Segmentation (New/Returning/Loyal)
SELECT
CASE
    WHEN previous_purchases <= 2 THEN 'New'
    WHEN previous_purchases BETWEEN 3 AND 7 THEN 'Returning'
    ELSE 'Loyal'
END AS customer_segment,

COUNT(*) AS total_customers,
ROUND(AVG(purchase_amount),2) AS avg_spend,
SUM(purchase_amount) AS revenue
FROM customer
GROUP BY customer_segment
ORDER BY revenue DESC;

-- Repeat Buyers vs Subscription Status
SELECT
    subscription_status,
	COUNT(*) AS repeat_buyers
FROM customer
WHERE previous_purchases > 5
GROUP BY subscription_status;

-- Highest Revenue Categories
SELECT
    category,
    SUM(purchase_amount) AS total_revenue,
    ROUND(AVG(purchase_amount),2) AS avg_purchase
FROM customer
GROUP BY category
ORDER BY total_revenue DESC;

-- Seasonal Revenue Analysis
SELECT
    season,
    COUNT(*) AS total_orders,
    SUM(purchase_amount) AS total_revenue,
    ROUND(AVG(purchase_amount),2) AS avg_purchase
FROM customer
GROUP BY season
ORDER BY total_revenue DESC;

-- Review Rating vs Purchase Amount
SELECT
    review_rating,
    ROUND(AVG(purchase_amount),2) AS avg_purchase,
    COUNT(*) AS customers
FROM customer
GROUP BY review_rating
ORDER BY review_rating;

