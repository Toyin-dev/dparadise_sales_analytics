-- ============================================================
-- DPARADISE SALES ANALYSIS
-- Tool: PostgreSQL
-- Source table: sales_raw
-- Dataset: 225 records (as verified during the project)
--
-- Purpose:
-- Explore sales data and answer practical business questions.
--
-- Note:
-- This script combines the earlier SQL practice queries with
-- the final business-analysis queries. Some earlier exercises
-- have been reconstructed from the queries practised during
-- the project.
-- ============================================================


-- ============================================================
-- SECTION 1: DATA EXPLORATION AND RETRIEVAL
-- ============================================================

-- 1. Count all records in the sales table.
SELECT
    COUNT(*) AS total_orders
FROM sales_raw;


-- 2. Display all unique products.
SELECT DISTINCT
    product AS product_name
FROM sales_raw
ORDER BY product_name;


-- 3. Display all unique order statuses.
SELECT DISTINCT
    order_status AS different_status
FROM sales_raw
ORDER BY different_status;


-- 4. Preview the first 10 records.
SELECT *
FROM sales_raw
LIMIT 10;


-- 5. Retrieve selected order details.
SELECT
    order_id,
    product,
    quantity,
    revenue
FROM sales_raw;


-- ============================================================
-- SECTION 2: FILTERING RECORDS
-- ============================================================

-- 6. Retrieve completed orders.
SELECT *
FROM sales_raw
WHERE LOWER(TRIM(order_status)) = 'completed';


-- 7. Retrieve cancelled orders.
SELECT *
FROM sales_raw
WHERE LOWER(TRIM(order_status)) = 'cancelled';


-- 8. Find orders with revenue greater than 5,000.
SELECT *
FROM sales_raw
WHERE revenue > 5000;


-- 9. Retrieve orders for Zobo.
SELECT *
FROM sales_raw
WHERE LOWER(TRIM(product)) = 'zobo';


-- 10. Find orders with a quantity greater than 1.
SELECT *
FROM sales_raw
WHERE quantity > 1;


-- ============================================================
-- SECTION 3: AGGREGATE FUNCTIONS
-- ============================================================

-- 11. Count all orders.
SELECT
    COUNT(*) AS total_orders
FROM sales_raw;


-- 12. Calculate total revenue.
SELECT
    SUM(revenue) AS total_revenue
FROM sales_raw;


-- 13. Calculate total quantity sold.
SELECT
    SUM(quantity) AS total_quantity
FROM sales_raw;


-- 14. Calculate average order revenue.
SELECT
    AVG(revenue) AS average_revenue
FROM sales_raw;


-- 15. Find the highest order revenue.
SELECT
    MAX(revenue) AS highest_revenue
FROM sales_raw;


-- 16. Find the lowest order revenue.
SELECT
    MIN(revenue) AS lowest_revenue
FROM sales_raw;


-- ============================================================
-- SECTION 4: GROUPING AND SORTING
-- ============================================================

-- 17. Count orders by product.
SELECT
    product,
    COUNT(*) AS number_of_orders
FROM sales_raw
GROUP BY product
ORDER BY number_of_orders DESC;


-- 18. Calculate revenue by product.
SELECT
    product,
    SUM(revenue) AS revenue_by_product
FROM sales_raw
GROUP BY product
ORDER BY revenue_by_product DESC;


-- 19. Calculate quantity sold by product.
SELECT
    product,
    SUM(quantity) AS quantity_by_product
FROM sales_raw
GROUP BY product
ORDER BY quantity_by_product DESC;


-- 20. Count orders by order status.
SELECT
    order_status,
    COUNT(*) AS number_of_orders
FROM sales_raw
GROUP BY order_status
ORDER BY number_of_orders DESC;


-- 21. Calculate revenue by sales channel.
SELECT
    channel,
    SUM(revenue) AS revenue_by_channel
FROM sales_raw
GROUP BY channel
ORDER BY revenue_by_channel DESC;


-- 22. Sort products by total revenue, highest first.
SELECT
    product,
    SUM(revenue) AS total_revenue
FROM sales_raw
GROUP BY product
ORDER BY total_revenue DESC;


-- 23. Sort order statuses by number of orders, highest first.
SELECT
    order_status,
    COUNT(*) AS number_of_orders
FROM sales_raw
GROUP BY order_status
ORDER BY number_of_orders DESC;


-- 24. Find products by total revenue where revenue exceeds 50,000.
SELECT
    product,
    SUM(revenue) AS total_revenue
FROM sales_raw
GROUP BY product
HAVING SUM(revenue) > 50000
ORDER BY total_revenue DESC;


-- 25. Find sales channels with more than 20 orders.
SELECT
    channel,
    COUNT(*) AS total_orders
FROM sales_raw
GROUP BY channel
HAVING COUNT(*) > 20
ORDER BY total_orders DESC;


-- 26. Sort products by total quantity sold, lowest first.
SELECT
    product,
    SUM(quantity) AS total_quantity
FROM sales_raw
GROUP BY product
ORDER BY total_quantity ASC;


-- ============================================================
-- SECTION 5: COMBINED BUSINESS ANALYSIS
-- ============================================================

-- 27. Calculate total revenue from completed orders.
SELECT
    SUM(revenue) AS total_completed_revenue
FROM sales_raw
WHERE LOWER(TRIM(order_status)) = 'completed';


-- 28. Calculate completed-order revenue by product.
SELECT
    product,
    SUM(revenue) AS total_revenue
FROM sales_raw
WHERE LOWER(TRIM(order_status)) = 'completed'
GROUP BY product
ORDER BY total_revenue DESC;


-- 29. Find the best-selling product by quantity
--     among completed orders.
SELECT
    product,
    SUM(quantity) AS total_quantity_sold
FROM sales_raw
WHERE LOWER(TRIM(order_status)) = 'completed'
GROUP BY product
ORDER BY total_quantity_sold DESC
LIMIT 1;


-- 30. Count completed orders by sales channel.
SELECT
    channel,
    COUNT(*) AS completed_orders
FROM sales_raw
WHERE LOWER(TRIM(order_status)) = 'completed'
GROUP BY channel
ORDER BY completed_orders DESC;


-- 31. Find products with more than 10 completed orders.
SELECT
    product,
    COUNT(*) AS completed_orders
FROM sales_raw
WHERE LOWER(TRIM(order_status)) = 'completed'
GROUP BY product
HAVING COUNT(*) > 10
ORDER BY completed_orders DESC;


-- ============================================================
-- SECTION 6: FINAL SALES PERFORMANCE QUESTIONS
-- ============================================================

-- 32. What percentage of all orders were completed?
SELECT
    COUNT(*) FILTER (
        WHERE LOWER(TRIM(order_status)) = 'completed'
    ) * 100.0 / COUNT(*) AS completed_percentage
FROM sales_raw;


-- 33. What percentage of all orders were cancelled?
SELECT
    COUNT(*) FILTER (
        WHERE LOWER(TRIM(order_status)) = 'cancelled'
    ) * 100.0 / COUNT(*) AS cancelled_percentage
FROM sales_raw;


-- 34. What is the average revenue per completed order?
SELECT
    AVG(revenue) AS average_revenue
FROM sales_raw
WHERE LOWER(TRIM(order_status)) = 'completed';


-- 35. Which sales channel generated the highest revenue
--     from completed orders?
SELECT
    channel,
    SUM(revenue) AS total_revenue
FROM sales_raw
WHERE LOWER(TRIM(order_status)) = 'completed'
GROUP BY channel
ORDER BY total_revenue DESC
LIMIT 1;


-- 36. Which product had the highest average revenue
--     per completed order?
SELECT
    product,
    AVG(revenue) AS average_revenue
FROM sales_raw
WHERE LOWER(TRIM(order_status)) = 'completed'
GROUP BY product
ORDER BY average_revenue DESC
LIMIT 1;


-- 37. Final order-status breakdown.
SELECT
    LOWER(TRIM(order_status)) AS order_status,
    COUNT(*) AS total_orders,
    COUNT(*) * 100.0 / SUM(COUNT(*)) OVER () AS percentage_of_orders
FROM sales_raw
GROUP BY LOWER(TRIM(order_status))
ORDER BY total_orders DESC;


-- ============================================================
-- END OF DPARADISE SALES ANALYSIS
-- ============================================================
