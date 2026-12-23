-- Day 6 Set 3: Telecom Usage and Billing
USE day6_telecom;

-- Q1. Total call minutes per plan
SELECT p.plan_name, ROUND(SUM(cr.duration_minutes),2) AS total_call_minutes
FROM plans p
INNER JOIN subscribers s ON s.plan_id = p.plan_id
INNER JOIN call_records cr ON cr.subscriber_id = s.subscriber_id
GROUP BY p.plan_id, p.plan_name
ORDER BY total_call_minutes DESC;

-- Q2. Subscribers exceeding their plan data limit (latest available usage month)
SELECT s.subscriber_name, s.mobile_number, p.plan_name,
       u.data_used_gb, p.data_limit_gb,
       ROUND(u.data_used_gb - p.data_limit_gb,2) AS excess_gb
FROM subscribers s
INNER JOIN plans p ON p.plan_id = s.plan_id
INNER JOIN usage_records u ON u.subscriber_id = s.subscriber_id
WHERE u.usage_month = (SELECT MAX(usage_month) FROM usage_records)
  AND u.data_used_gb > p.data_limit_gb
ORDER BY excess_gb DESC;

-- Q3. Month-wise invoice revenue
SELECT DATE_FORMAT(invoice_date,'%Y-%m') AS invoice_month,
       ROUND(SUM(amount),2) AS billed_revenue
FROM invoices
GROUP BY DATE_FORMAT(invoice_date,'%Y-%m')
ORDER BY invoice_month;

-- Q4. Invoices overdue by more than 15 days; format invoice number and calculate due status.
SELECT CONCAT('TEL-',SUBSTRING(invoice_number,5)) AS formatted_invoice_number,
       subscriber_id, amount, due_date,
       DATEDIFF(CURDATE(),due_date) AS days_overdue,
       CASE
         WHEN invoice_status = 'PAID' THEN 'PAID'
         WHEN due_date < CURDATE() THEN 'OVERDUE'
         ELSE 'NOT DUE'
       END AS due_date_status
FROM invoices
WHERE invoice_status <> 'PAID'
  AND DATEDIFF(CURDATE(),due_date) > 15
ORDER BY days_overdue DESC;

-- Q5. Subscribers with no usage record (LEFT JOIN)
SELECT s.subscriber_id, s.subscriber_name, s.mobile_number
FROM subscribers s
LEFT JOIN usage_records u ON u.subscriber_id = s.subscriber_id
WHERE u.usage_id IS NULL;

-- Q6. Average revenue per user (ARPU) by circle
SELECT s.circle,
       ROUND(SUM(i.amount) / NULLIF(COUNT(DISTINCT s.subscriber_id),0),2) AS arpu
FROM subscribers s
LEFT JOIN invoices i ON i.subscriber_id = s.subscriber_id
GROUP BY s.circle
ORDER BY arpu DESC;

-- Q7. Plan popularity (subscriber count per plan)
SELECT p.plan_name, COUNT(s.subscriber_id) AS subscriber_count
FROM plans p
LEFT JOIN subscribers s ON s.plan_id = p.plan_id
GROUP BY p.plan_id, p.plan_name
ORDER BY subscriber_count DESC, p.plan_name;

-- Q8. Top 10 data consumers in the latest usage month
SELECT s.subscriber_name, s.circle, p.plan_name,
       COALESCE(u.data_used_gb,0) AS data_used_gb
FROM usage_records u
INNER JOIN subscribers s ON s.subscriber_id = u.subscriber_id
INNER JOIN plans p ON p.plan_id = s.plan_id
WHERE u.usage_month = (SELECT MAX(usage_month) FROM usage_records)
ORDER BY COALESCE(u.data_used_gb,0) DESC
LIMIT 10;

-- NULL behaviour: SUM and AVG ignore NULL; COALESCE/IFNULL replaces NULL with zero.
SELECT COUNT(*) AS usage_rows,
       COUNT(data_used_gb) AS rows_with_reported_usage,
       SUM(data_used_gb) AS sum_ignoring_null,
       AVG(data_used_gb) AS average_ignoring_null,
       SUM(COALESCE(data_used_gb,0)) AS sum_after_null_to_zero,
       AVG(IFNULL(data_used_gb,0)) AS average_after_null_to_zero
FROM usage_records;

-- Join + GROUP BY + aggregate: revenue per plan and circle.
SELECT p.plan_name, s.circle, ROUND(SUM(i.amount),2) AS total_revenue
FROM plans p
INNER JOIN subscribers s ON s.plan_id = p.plan_id
INNER JOIN invoices i ON i.subscriber_id = s.subscriber_id
GROUP BY p.plan_id, p.plan_name, s.circle
ORDER BY p.plan_name, total_revenue DESC;
