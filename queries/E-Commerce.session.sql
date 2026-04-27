SELECT SUM(total_amount) AS total_revenue
FROM orders
WHERE status = 'Completed';

SELECT status,
       COUNT(*)          AS num_orders,
       SUM(total_amount) AS revenue
FROM orders
GROUP BY status
ORDER BY revenue DESC;

SELECT EXTRACT(MONTH FROM order_date) AS month,
       EXTRACT(YEAR  FROM order_date) AS year,
       COUNT(*)                        AS num_orders,
       ROUND(SUM(total_amount), 2)     AS monthly_revenue
FROM orders
WHERE status = 'Completed'
GROUP BY year, month
ORDER BY year, month;

SELECT COUNT(product_id), category_id, product_name
FROM products
GROUP BY product_id;