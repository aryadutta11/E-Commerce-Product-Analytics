CREATE DATABASE ecommerce_product_analytics;
USE ecommerce_product_analytics;

USE ecommerce_product_analytics;

CREATE TABLE ecommerce_events (

    event_time DATETIME NOT NULL,

    event_type VARCHAR(50) NOT NULL,

    product_id BIGINT NOT NULL,

    category_id BIGINT,

    category_code VARCHAR(255),

    brand VARCHAR(100),

    price DECIMAL(12,2) NOT NULL,

    user_id BIGINT NOT NULL,

    user_session VARCHAR(100) NOT NULL

);

SELECT COUNT(*) AS total_records
FROM ecommerce_events;

SELECT COUNT(DISTINCT user_id) AS unique_users
FROM ecommerce_events;

SELECT
    event_type,
    COUNT(*) AS event_count
FROM ecommerce_events
GROUP BY event_type
ORDER BY event_count DESC;

SELECT
    COUNT(*) AS total_records,
    SUM(event_time IS NULL) AS missing_event_time,
    SUM(event_type IS NULL) AS missing_event_type,
    SUM(product_id IS NULL) AS missing_product_id,
    SUM(user_id IS NULL) AS missing_user_id,
    SUM(user_session IS NULL) AS missing_session,
    SUM(price IS NULL) AS missing_price
FROM ecommerce_events;

-- Analysis 1: Event Distribution
-- Objective: Understand the distribution of recorded product interactions
SELECT
    event_type,
    COUNT(*) AS total_events,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM ecommerce_events),
        2
    ) AS event_percentage
FROM ecommerce_events
GROUP BY event_type
ORDER BY total_events DESC;

-- Analysis 2: Unique Users by Event Type
-- Objective: Compare unique users and total events for each event type.
SELECT
    event_type,
    COUNT(DISTINCT user_id) AS unique_users,
    COUNT(*) AS total_events
FROM ecommerce_events
GROUP BY event_type
ORDER BY unique_users DESC;

-- Analysis 3: Overall User Engagement
-- Objective: Calculate total users, total events and average events per user.
SELECT
    COUNT(DISTINCT user_id) AS total_users,
    COUNT(*) AS total_events,
    ROUND(
        COUNT(*) * 1.0 / COUNT(DISTINCT user_id),
        2
    ) AS avg_events_per_user
FROM ecommerce_events;

-- Analysis 4: User Activity Segmentation
-- Objective: Segment users based on the number of recorded events.
SELECT
    event_count,
    COUNT(*) AS number_of_users
FROM (
    SELECT
        user_id,
        COUNT(*) AS event_count
    FROM ecommerce_events
    GROUP BY user_id
) AS user_activity
GROUP BY event_count
ORDER BY event_count;

-- Analysis 5: Category-Level Product Performance
-- Objective: Compare views, cart additions, purchases and cart removals
-- across product categories.
SELECT
    category_code,
    event_type,
    COUNT(*) AS total_events,
    COUNT(DISTINCT user_id) AS unique_users
FROM ecommerce_events
GROUP BY
    category_code,
    event_type
ORDER BY
    category_code,
    total_events DESC;

-- Analysis 6: Brand-Level Product Performance
-- Objective: Compare product views, cart additions, purchases
-- and cart removals across brands.
SELECT
    brand,
    event_type,
    COUNT(*) AS total_events,
    COUNT(DISTINCT user_id) AS unique_users
FROM ecommerce_events
GROUP BY
    brand,
    event_type
ORDER BY
    brand,
    total_events DESC;

-- Analysis 7: Price Distribution by Event Type
-- Objective: Compare average, minimum and maximum recorded prices
-- across event types.
SELECT
    event_type,
    COUNT(*) AS total_events,
    ROUND(AVG(price), 2) AS average_price,
    ROUND(MIN(price), 2) AS minimum_price,
    ROUND(MAX(price), 2) AS maximum_price
FROM ecommerce_events
GROUP BY event_type
ORDER BY average_price DESC;

-- Analysis 8: Monthly Event Trends
-- Objective: Analyse monthly event volumes and unique users
-- to understand changes in recorded product activity over time.
SELECT
    DATE_FORMAT(event_time, '%Y-%m') AS event_month,
    event_type,
    COUNT(*) AS total_events,
    COUNT(DISTINCT user_id) AS unique_users
FROM ecommerce_events
GROUP BY
    DATE_FORMAT(event_time, '%Y-%m'),
    event_type
ORDER BY
    event_month,
    event_type;

-- Analysis 9: Top Viewed Products
-- Objective: Identify products with the highest recorded view activity
-- and compare their cart and purchase event counts.    
SELECT
    product_id,
    COUNT(CASE WHEN event_type = 'view' THEN 1 END) AS total_views,
    COUNT(CASE WHEN event_type = 'cart' THEN 1 END) AS total_cart_events,
    COUNT(CASE WHEN event_type = 'purchase' THEN 1 END) AS total_purchase_events,
    COUNT(DISTINCT user_id) AS unique_users
FROM ecommerce_events
GROUP BY product_id
ORDER BY total_views DESC
LIMIT 10;


SELECT
    product_id,
    category_code,
    brand,
    COUNT(*) AS total_purchase_events,
    COUNT(DISTINCT user_id) AS unique_buyers,
    ROUND(AVG(price), 2) AS average_product_price
FROM ecommerce_events
WHERE event_type = 'purchase'
GROUP BY
    product_id,
    category_code,
    brand
ORDER BY total_purchase_events DESC
LIMIT 10;

-- Analysis 11: Purchase Event Value Analysis
-- Objective: Calculate the total recorded purchase-value proxy,
-- number of purchase events, unique buyers and purchase price statistics.
SELECT
    COUNT(*) AS total_purchase_events,
    COUNT(DISTINCT user_id) AS unique_buyers,
    ROUND(SUM(price), 2) AS total_purchase_value_proxy,
    ROUND(AVG(price), 2) AS average_purchase_event_price,
    ROUND(MIN(price), 2) AS minimum_purchase_price,
    ROUND(MAX(price), 2) AS maximum_purchase_price
FROM ecommerce_events
WHERE event_type = 'purchase';

-- Analysis 12: Daily Event Trends
-- Objective: Analyse daily event volumes and unique users
-- to understand day-to-day changes in recorded activity.
SELECT
    DATE(event_time) AS event_date,
    COUNT(*) AS total_events,
    COUNT(DISTINCT user_id) AS unique_users
FROM ecommerce_events
GROUP BY DATE(event_time)
ORDER BY event_date;

-- Analysis 13.1: User Purchase Behaviour
-- Objective: Identify users with multiple recorded purchase events
-- and calculate their purchase-event counts and recorded purchase-value proxy.
SELECT
    user_id,
    COUNT(*) AS total_purchase_events,
    ROUND(SUM(price), 2) AS purchase_value_proxy
FROM ecommerce_events
WHERE event_type = 'purchase'
GROUP BY user_id
HAVING COUNT(*) > 1
ORDER BY total_purchase_events DESC;

-- Analysis 13.2: User Purchase Behaviour
-- Objective: Identify users with multiple recorded purchase events
-- and summarise their purchase-event frequency.
SELECT
    COUNT(*) AS users_with_multiple_purchase_events,
    SUM(purchase_count) AS total_purchase_events_from_these_users,
    MAX(purchase_count) AS maximum_purchase_events_by_one_user
FROM (
    SELECT
        user_id,
        COUNT(*) AS purchase_count
    FROM ecommerce_events
    WHERE event_type = 'purchase'
    GROUP BY user_id
    HAVING COUNT(*) > 1
) AS repeat_purchase_users;

-- Analysis 14: Category-wise Purchase Value
-- Objective: Compare recorded purchase-event counts, unique buyers
-- and purchase-value proxy across product categories.
SELECT
    category_code,
    COUNT(*) AS total_purchase_events,
    COUNT(DISTINCT user_id) AS unique_buyers,
    ROUND(SUM(price), 2) AS purchase_value_proxy,
    ROUND(AVG(price), 2) AS average_purchase_event_price
FROM ecommerce_events
WHERE event_type = 'purchase'
GROUP BY category_code
ORDER BY purchase_value_proxy DESC;

-- Analysis 15: Brand-wise Purchase Value
-- Objective: Compare recorded purchase-event counts, unique buyers
-- and purchase-value proxy across brands.
SELECT
    brand,
    COUNT(*) AS total_purchase_events,
    COUNT(DISTINCT user_id) AS unique_buyers,
    ROUND(SUM(price), 2) AS purchase_value_proxy,
    ROUND(AVG(price), 2) AS average_purchase_event_price
FROM ecommerce_events
WHERE event_type = 'purchase'
GROUP BY brand
ORDER BY purchase_value_proxy DESC;