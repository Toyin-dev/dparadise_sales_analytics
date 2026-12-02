
-- completed percentage
SELECT 
	COUNT(*) FILTER(
		WHERE LOWER(TRIM(order_status)) = 'completed')
		* 100.0 / COUNT(*) AS completed_percentage
	FROM sales_raw;


-- cancelled percentage
SELECT 
	COUNT(*) FILTER(
		WHERE LOWER(TRIM(order_status)) = 'cancelled')
		* 100.0 / COUNT(*) AS cancelled_percentage
	FROM sales_raw;



SELECT 
	AVG(revenue) AS average_revenue
	FROM sales_raw
	WHERE LOWER(TRIM(order_status)) = 'completed';


SELECT
	channel,
	SUM(revenue) AS total_revenue
FROM sales_raw
	WHERE LOWER(TRIM(order_status)) = 'completed'
	GROUP BY channel
	ORDER BY total_revenue DESC
	LIMIT 1;



SELECT
	product,
	AVG(revenue) AS average_revenue
FROM sales_raw
	WHERE LOWER(TRIM(order_status)) = 'completed'
	GROUP BY product
	ORDER BY average_revenue DESC
	LIMIT 1;