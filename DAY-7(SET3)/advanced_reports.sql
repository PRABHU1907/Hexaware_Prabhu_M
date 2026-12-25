USE day7_retail;

-- Q1. Products with return rate above 10 percent (returned quantity / sold quantity).
SELECT p.product_id,p.product_name,
       SUM(COALESCE(r.quantity,0))*100.0/SUM(s.quantity) AS return_rate_percent
FROM products p
JOIN sales s ON s.product_id=p.product_id
LEFT JOIN returns r ON r.sale_id=s.sale_id
GROUP BY p.product_id,p.product_name
HAVING SUM(COALESCE(r.quantity,0))*100.0/SUM(s.quantity)>10;

-- Q2. Customers with returns but no refund.
SELECT DISTINCT c.customer_id,c.customer_name
FROM customers c
JOIN sales s ON s.customer_id=c.customer_id
JOIN returns r ON r.sale_id=s.sale_id
WHERE NOT EXISTS (SELECT 1 FROM refunds f WHERE f.return_id=r.return_id);

-- Q3. Store(s) with the highest total refund value.
SELECT st.store_id,st.store_name,SUM(f.refund_amount) AS total_refund
FROM stores st
JOIN sales s ON s.store_id=st.store_id
JOIN returns r ON r.sale_id=s.sale_id
JOIN refunds f ON f.return_id=r.return_id
GROUP BY st.store_id,st.store_name
HAVING SUM(f.refund_amount)=(
  SELECT MAX(store_refund)
  FROM (
    SELECT SUM(f2.refund_amount) AS store_refund
    FROM sales s2 JOIN returns r2 ON r2.sale_id=s2.sale_id
    JOIN refunds f2 ON f2.return_id=r2.return_id
    GROUP BY s2.store_id
  ) AS refund_totals
);

-- Q4. Employees and their managers (self join).
SELECT e.employee_name AS employee,m.employee_name AS manager
FROM employees e LEFT JOIN employees m ON m.employee_id=e.manager_id;

-- Q5. Every store and its refund total, including stores with no refunds.
SELECT st.store_id,st.store_name,COALESCE(SUM(f.refund_amount),0) AS refund_total
FROM stores st
LEFT JOIN sales s ON s.store_id=st.store_id
LEFT JOIN returns r ON r.sale_id=s.sale_id
LEFT JOIN refunds f ON f.return_id=r.return_id
GROUP BY st.store_id,st.store_name;

-- Q6. Return details with product and customer names.
SELECT r.return_id,p.product_name,c.customer_name,r.quantity,r.reason
FROM returns r
JOIN sales s ON s.sale_id=r.sale_id
JOIN products p ON p.product_id=s.product_id
JOIN customers c ON c.customer_id=s.customer_id;

-- Q7. Sales and return quantities, retaining sales with no return.
SELECT s.sale_id,p.product_name,s.quantity,COALESCE(SUM(r.quantity),0) AS returned_quantity
FROM sales s JOIN products p ON p.product_id=s.product_id
LEFT JOIN returns r ON r.sale_id=s.sale_id
GROUP BY s.sale_id,p.product_name,s.quantity;

-- Q8. NULL pitfall: NOT IN can return no rows if the subquery contains NULL.
-- Demonstration query (returns zero rows if NULL is present in the subquery):
SELECT c.customer_id,c.customer_name
FROM customers c
WHERE c.customer_id NOT IN (
  SELECT s.customer_id FROM sales s
  LEFT JOIN returns r ON r.sale_id=s.sale_id
  WHERE r.return_id IS NULL
  UNION SELECT NULL
);
-- Correct anti-join using NOT EXISTS:
SELECT c.customer_id,c.customer_name
FROM customers c
WHERE NOT EXISTS (
  SELECT 1 FROM sales s
  WHERE s.customer_id=c.customer_id
    AND NOT EXISTS (SELECT 1 FROM returns r WHERE r.sale_id=s.sale_id)
);

-- Q9. Stores whose refund total is greater than ANY other store in the same region.
WITH store_refunds AS (
  SELECT st.store_id,st.store_name,st.region,COALESCE(SUM(f.refund_amount),0) AS refund_total
  FROM stores st
  LEFT JOIN sales s ON s.store_id=st.store_id
  LEFT JOIN returns r ON r.sale_id=s.sale_id
  LEFT JOIN refunds f ON f.return_id=r.return_id
  GROUP BY st.store_id,st.store_name,st.region
)
SELECT sr.store_id,sr.store_name,sr.region,sr.refund_total
FROM store_refunds sr
WHERE sr.refund_total > ANY (
  SELECT other.refund_total FROM store_refunds other
  WHERE other.region=sr.region AND other.store_id<>sr.store_id
);

-- Q10. Stores whose refund total is greater than ALL other stores in the same region.
WITH store_refunds AS (
  SELECT st.store_id,st.store_name,st.region,COALESCE(SUM(f.refund_amount),0) AS refund_total
  FROM stores st
  LEFT JOIN sales s ON s.store_id=st.store_id
  LEFT JOIN returns r ON r.sale_id=s.sale_id
  LEFT JOIN refunds f ON f.return_id=r.return_id
  GROUP BY st.store_id,st.store_name,st.region
)
SELECT sr.store_id,sr.store_name,sr.region,sr.refund_total
FROM store_refunds sr
WHERE EXISTS (
  SELECT 1 FROM store_refunds other
  WHERE other.region=sr.region AND other.store_id<>sr.store_id
)
AND sr.refund_total > ALL (
  SELECT other.refund_total FROM store_refunds other
  WHERE other.region=sr.region AND other.store_id<>sr.store_id
);

-- Q11. Nested subquery 1: customers whose refund total is above the average customer refund.
SELECT c.customer_id,c.customer_name,SUM(f.refund_amount) AS customer_refund
FROM customers c
JOIN sales s ON s.customer_id=c.customer_id
JOIN returns r ON r.sale_id=s.sale_id
JOIN refunds f ON f.return_id=r.return_id
GROUP BY c.customer_id,c.customer_name
HAVING SUM(f.refund_amount) > (
  SELECT AVG(customer_total) FROM (
    SELECT SUM(f2.refund_amount) AS customer_total
    FROM sales s2 JOIN returns r2 ON r2.sale_id=s2.sale_id
    JOIN refunds f2 ON f2.return_id=r2.return_id
    GROUP BY s2.customer_id
  ) AS customer_refund_totals
);

-- Q12. Nested subquery 2: product(s) with the second-highest distinct returned quantity total.
SELECT p.product_id,p.product_name,SUM(r.quantity) AS returned_units
FROM products p JOIN sales s ON s.product_id=p.product_id
JOIN returns r ON r.sale_id=s.sale_id
GROUP BY p.product_id,p.product_name
HAVING SUM(r.quantity)=(
  SELECT MAX(product_units) FROM (
    SELECT SUM(r2.quantity) AS product_units
    FROM sales s2 JOIN returns r2 ON r2.sale_id=s2.sale_id
    GROUP BY s2.product_id
  ) AS product_return_totals
  WHERE product_units < (
    SELECT MAX(product_units2) FROM (
      SELECT SUM(r3.quantity) AS product_units2
      FROM sales s3 JOIN returns r3 ON r3.sale_id=s3.sale_id
      GROUP BY s3.product_id
    ) AS all_product_return_totals
  )
);
