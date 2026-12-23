-- Day 6 Set 1: Retail Sales Reporting
USE day6_retail_sales;

-- Q1. Top 5 products by revenue
SELECT p.product_id, p.product_name,
       ROUND(SUM(oi.quantity * oi.unit_price),2) AS revenue
FROM products p
INNER JOIN order_items oi ON oi.product_id = p.product_id
INNER JOIN orders o ON o.order_id = oi.order_id
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC
LIMIT 5;

-- Q2. Month-wise sales (current year)
SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month,
       ROUND(SUM(oi.quantity * oi.unit_price),2) AS monthly_sales
FROM orders o
INNER JOIN order_items oi ON oi.order_id = o.order_id
WHERE YEAR(o.order_date) = YEAR(CURDATE())
GROUP BY DATE_FORMAT(o.order_date,'%Y-%m')
ORDER BY sales_month;

-- Q3. Customers with more than three orders (HAVING filters groups)
SELECT c.customer_id, UPPER(c.customer_name) AS customer_name,
       COUNT(o.order_id) AS order_count
FROM customers c
INNER JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 3;

-- Q4. Average basket value per city
SELECT c.city, ROUND(AVG(order_totals.order_total),2) AS average_basket_value
FROM customers c
INNER JOIN (
  SELECT o.order_id, o.customer_id, SUM(oi.quantity * oi.unit_price) AS order_total
  FROM orders o
  INNER JOIN order_items oi ON oi.order_id = o.order_id
  GROUP BY o.order_id, o.customer_id
) AS order_totals ON order_totals.customer_id = c.customer_id
GROUP BY c.city
ORDER BY c.city;

-- Q5. Orders without a payment (LEFT JOIN keeps unmatched orders)
SELECT o.order_id, c.customer_name, o.order_date,
       CONCAT('ORD-',LPAD(o.order_id,5,'0')) AS display_order_number
FROM orders o
INNER JOIN customers c ON c.customer_id = o.customer_id
LEFT JOIN payments pay ON pay.order_id = o.order_id
WHERE pay.payment_id IS NULL;

-- Q6. Customers with no orders
SELECT c.customer_id, c.customer_name, c.city
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- Q7. Product-category revenue share
SELECT p.category,
       ROUND(SUM(oi.quantity * oi.unit_price),2) AS category_revenue,
       ROUND(100 * SUM(oi.quantity * oi.unit_price) /
         (SELECT SUM(quantity * unit_price) FROM order_items),2) AS revenue_share_percent
FROM products p
INNER JOIN order_items oi ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;

-- Q8. Day with the highest sales
SELECT o.order_date, ROUND(SUM(oi.quantity * oi.unit_price),2) AS daily_sales
FROM orders o
INNER JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_date
ORDER BY daily_sales DESC
LIMIT 1;

-- Function demonstration: DATEDIFF, CONCAT, UPPER, DATE_FORMAT and ROUND
SELECT customer_id,
       CONCAT(UPPER(customer_name),' - ',city) AS customer_label,
       DATEDIFF(CURDATE(),created_at) AS customer_age_days,
       DATE_FORMAT(created_at,'%d-%b-%Y') AS joined_date
FROM customers
ORDER BY customer_id;

-- NULL behaviour: COUNT(*) counts rows; COUNT(column), SUM and AVG ignore NULL values.
SELECT COUNT(*) AS total_payment_rows,
       COUNT(payment_date) AS payments_with_date,
       SUM(payment_date IS NULL) AS rows_with_null_payment_date,
       SUM(amount) AS total_payment_amount,
       AVG(amount) AS average_payment_amount
FROM payments;

-- Explicit NULL example for aggregate functions.
SELECT COUNT(*) AS rows_in_example,
       COUNT(x) AS non_null_values,
       SUM(x) AS sum_ignoring_null,
       AVG(x) AS average_ignoring_null
FROM (SELECT 10 AS x UNION ALL SELECT NULL UNION ALL SELECT 30) AS null_demo;

-- WHERE vs HAVING:
-- WHERE filters individual rows before grouping; HAVING filters groups after aggregation.
-- Example: WHERE order_date >= ... filters orders first; HAVING COUNT(*) > 3 filters customer groups.
SELECT customer_id, COUNT(*) AS orders_in_last_120_days
FROM orders
WHERE order_date >= DATE_SUB(CURDATE(),INTERVAL 120 DAY)
GROUP BY customer_id
HAVING COUNT(*) > 1;
