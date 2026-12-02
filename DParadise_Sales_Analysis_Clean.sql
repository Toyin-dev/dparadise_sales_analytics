-- ============================================================
-- DPARADISE SALES ANALYSIS
-- Database: PostgreSQL
-- Source table: sales_raw
-- Purpose: Answer five sales performance business questions
-- ============================================================


-- 1. What percentage of all orders were completed?
SELECT
    COUNT(*) FILTER (
        WHERE LOWER(TRIM(order_status)) = 'completed'
    ) * 100.0 / COUNT(*) AS completed_percentage
FROM sales_raw;


-- 2. What percentage of all orders were cancelled?
SELECT
    COUNT(*) FILTER (
        WHERE LOWER(TRIM(order_status)) = 'cancelled'
    ) * 100.0 / COUNT(*) AS cancelled_percentage
FROM sales_raw;


-- 3. What is the average revenue per completed order?
SELECT
    AVG(revenue) AS average_revenue
FROM sales_raw
WHERE LOWER(TRIM(order_status)) = 'completed';


-- 4. Which sales channel generated the highest revenue
--    from completed orders?
SELECT
    channel,
    SUM(revenue) AS total_revenue
FROM sales_raw
WHERE LOWER(TRIM(order_status)) = 'completed'
GROUP BY channel
ORDER BY total_revenue DESC
LIMIT 1;


-- 5. Which product had the highest average revenue
--    per completed order?
SELECT
    product,
    AVG(revenue) AS average_revenue
FROM sales_raw
WHERE LOWER(TRIM(order_status)) = 'completed'
GROUP BY product
ORDER BY average_revenue DESC
LIMIT 1;
