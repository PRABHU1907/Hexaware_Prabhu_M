-- Day 6 Set 2: Insurance Policy Reporting
USE day6_insurance;

-- Q1. Policies expiring in the next 30 days
SELECT policy_number, policy_status, expiry_date,
       DATEDIFF(expiry_date,CURDATE()) AS days_to_expiry
FROM policies
WHERE expiry_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(),INTERVAL 30 DAY)
ORDER BY expiry_date;

-- Q2. Premium per insurance product
SELECT ip.product_name, ROUND(SUM(p.annual_premium),2) AS total_annual_premium,
       ROUND(AVG(p.annual_premium),2) AS average_policy_premium
FROM insurance_products ip
INNER JOIN policies p ON p.product_id = ip.product_id
GROUP BY ip.product_id, ip.product_name
ORDER BY total_annual_premium DESC;

-- Q3. Customers with more than one active policy (GROUP BY + HAVING)
SELECT c.customer_id, c.customer_name, COUNT(*) AS active_policy_count
FROM customers c
INNER JOIN policies p ON p.customer_id = c.customer_id
WHERE p.policy_status = 'ACTIVE'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(*) > 1;

-- Q4. Claim ratio per product; products above 60% are identified with HAVING.
-- Aggregate claims by product separately to avoid multiplying premiums by claim rows.
SELECT ip.product_name, COALESCE(ca.total_claims,0) AS total_claims,
       pa.total_premium,
       ROUND(100 * COALESCE(ca.total_claims,0) / NULLIF(pa.total_premium,0),2) AS claim_ratio_percent
FROM insurance_products ip
INNER JOIN (
  SELECT product_id, SUM(annual_premium) AS total_premium
  FROM policies GROUP BY product_id
) pa ON pa.product_id = ip.product_id
LEFT JOIN (
  SELECT p.product_id, SUM(cl.claim_amount) AS total_claims
  FROM policies p INNER JOIN claims cl ON cl.policy_id = p.policy_id
  GROUP BY p.product_id
) ca ON ca.product_id = ip.product_id
GROUP BY ip.product_id, ip.product_name, ca.total_claims, pa.total_premium
HAVING claim_ratio_percent > 60
ORDER BY claim_ratio_percent DESC;

-- Q5. Policies without claims (LEFT JOIN preserves policies with no matching claim)
SELECT p.policy_number, c.customer_name, ip.product_name, p.annual_premium
FROM policies p
INNER JOIN customers c ON c.customer_id = p.customer_id
INNER JOIN insurance_products ip ON ip.product_id = p.product_id
LEFT JOIN claims cl ON cl.policy_id = p.policy_id
WHERE cl.claim_id IS NULL;

-- Q6. Average premium by age band using CASE, CONCAT and DATEDIFF.
SELECT CASE
         WHEN TIMESTAMPDIFF(YEAR,c.date_of_birth,CURDATE()) < 30 THEN 'Under 30'
         WHEN TIMESTAMPDIFF(YEAR,c.date_of_birth,CURDATE()) < 45 THEN '30-44'
         WHEN TIMESTAMPDIFF(YEAR,c.date_of_birth,CURDATE()) < 60 THEN '45-59'
         ELSE '60+'
       END AS age_band,
       CONCAT('Age band: ',
         CASE
           WHEN TIMESTAMPDIFF(YEAR,c.date_of_birth,CURDATE()) < 30 THEN 'Under 30'
           WHEN TIMESTAMPDIFF(YEAR,c.date_of_birth,CURDATE()) < 45 THEN '30-44'
           WHEN TIMESTAMPDIFF(YEAR,c.date_of_birth,CURDATE()) < 60 THEN '45-59'
           ELSE '60+'
         END) AS band_label,
       ROUND(AVG(p.annual_premium),2) AS average_premium
FROM customers c
INNER JOIN policies p ON p.customer_id = c.customer_id
GROUP BY age_band, band_label
ORDER BY age_band;

-- Q7. Monthly new policies for the last 6 months, including months with zero policies.
WITH RECURSIVE months AS (
  SELECT DATE_FORMAT(DATE_SUB(CURDATE(),INTERVAL 5 MONTH),'%Y-%m-01') AS month_start
  UNION ALL
  SELECT DATE_ADD(month_start,INTERVAL 1 MONTH)
  FROM months
  WHERE month_start < DATE_FORMAT(CURDATE(),'%Y-%m-01')
)
SELECT DATE_FORMAT(m.month_start,'%Y-%m') AS policy_month,
       COUNT(p.policy_id) AS new_policy_count
FROM months m
LEFT JOIN policies p
  ON p.start_date >= m.month_start
 AND p.start_date < DATE_ADD(m.month_start,INTERVAL 1 MONTH)
GROUP BY m.month_start
ORDER BY m.month_start;

-- Q8. Top 5 agents by premium; SUBSTRING masks policy identifiers in the detail output.
SELECT a.agent_name,
       ROUND(SUM(p.annual_premium),2) AS total_premium_sold,
       GROUP_CONCAT(CONCAT(SUBSTRING(p.policy_number,1,7),'*****') ORDER BY p.policy_id) AS masked_policy_refs
FROM agents a
INNER JOIN policies p ON p.agent_id = a.agent_id
GROUP BY a.agent_id, a.agent_name
ORDER BY total_premium_sold DESC
LIMIT 5;

-- CROSS JOIN demonstration: every product paired with each reporting status.
-- CROSS JOIN is intentional here to generate all possible product/status combinations.
SELECT ip.product_name, status_list.policy_status
FROM insurance_products ip
CROSS JOIN (SELECT 'ACTIVE' AS policy_status UNION ALL SELECT 'EXPIRED') AS status_list
ORDER BY ip.product_name, status_list.policy_status;

-- Join choices: INNER JOIN returns matching related records; LEFT JOIN retains unmatched policies;
-- CROSS JOIN creates the complete product x status combination grid.
