USE day7_logistics;

-- Q1. Shipments delayed by more than two days, with carrier and hub names.
SELECT s.shipment_id, c.carrier_name, oh.hub_name AS origin_hub,
       dh.hub_name AS destination_hub,
       DATEDIFF(s.delivered_at, s.promised_date) AS delay_days
FROM shipments s
JOIN carriers c ON c.carrier_id=s.carrier_id
JOIN hubs oh ON oh.hub_id=s.origin_hub_id
JOIN hubs dh ON dh.hub_id=s.destination_hub_id
WHERE s.delivered_at IS NOT NULL
  AND DATEDIFF(s.delivered_at,s.promised_date)>2;

-- Q2. Hubs with no outbound shipments (LEFT JOIN).
SELECT h.hub_id,h.hub_name
FROM hubs h
LEFT JOIN shipments s ON s.origin_hub_id=h.hub_id
WHERE s.shipment_id IS NULL;

-- Q3. Employees and their supervisors (self join).
SELECT e.employee_name AS employee, m.employee_name AS supervisor
FROM employees e
LEFT JOIN employees m ON m.employee_id=e.supervisor_id;

-- Q4. Every shipment with its customer and carrier (INNER JOIN).
SELECT s.shipment_id,cu.customer_name,c.carrier_name,s.shipping_cost
FROM shipments s
INNER JOIN customers cu ON cu.customer_id=s.customer_id
INNER JOIN carriers c ON c.carrier_id=s.carrier_id;

-- Q5. All hubs and their outbound shipment counts, including zero (LEFT JOIN).
SELECT h.hub_name,COUNT(s.shipment_id) AS outbound_count
FROM hubs h LEFT JOIN shipments s ON s.origin_hub_id=h.hub_id
GROUP BY h.hub_id,h.hub_name;

-- Q6. Shipments and their latest recorded delivery event (LEFT JOIN + grouped subquery).
SELECT s.shipment_id,de.event_status,de.event_date
FROM shipments s
LEFT JOIN (
  SELECT shipment_id,MAX(event_date) AS latest_event
  FROM delivery_events GROUP BY shipment_id
) x ON x.shipment_id=s.shipment_id
LEFT JOIN delivery_events de
  ON de.shipment_id=x.shipment_id AND de.event_date=x.latest_event;

-- Q7. Customers who have shipped to every hub (NOT EXISTS relational division).
SELECT cu.customer_id,cu.customer_name
FROM customers cu
WHERE NOT EXISTS (
  SELECT 1 FROM hubs h
  WHERE NOT EXISTS (
    SELECT 1 FROM shipments s
    WHERE s.customer_id=cu.customer_id
      AND s.destination_hub_id=h.hub_id
  )
);

-- Q8. Customers who have shipped to at least one hub using IN.
SELECT customer_id,customer_name
FROM customers
WHERE customer_id IN (SELECT customer_id FROM shipments);

-- Q9. Carriers whose average delivery delay is above the overall average.
-- ANY demonstrates comparison against the set of carrier averages.
SELECT c.carrier_id,c.carrier_name,AVG(DATEDIFF(s.delivered_at,s.promised_date)) AS avg_delay
FROM carriers c JOIN shipments s ON s.carrier_id=c.carrier_id
WHERE s.delivered_at IS NOT NULL
GROUP BY c.carrier_id,c.carrier_name
HAVING AVG(DATEDIFF(s.delivered_at,s.promised_date)) > ANY (
  SELECT AVG(DATEDIFF(s2.delivered_at,s2.promised_date))
  FROM shipments s2
  WHERE s2.delivered_at IS NOT NULL
);

-- Q10. Hubs with at least one shipment costing more than ALL shipments from other hubs.
SELECT h.hub_id,h.hub_name
FROM hubs h
WHERE EXISTS (
  SELECT 1 FROM shipments s
  WHERE s.origin_hub_id=h.hub_id
    AND s.shipping_cost > ALL (
      SELECT s2.shipping_cost FROM shipments s2
      WHERE s2.origin_hub_id<>h.hub_id
    )
);

-- Q11. Same result as a subquery: customers with shipments.
-- Subquery form:
SELECT customer_id,customer_name FROM customers
WHERE customer_id IN (SELECT customer_id FROM shipments);
-- Join rewrite:
SELECT DISTINCT cu.customer_id,cu.customer_name
FROM customers cu JOIN shipments s ON s.customer_id=cu.customer_id;

-- Q12. Same result as a subquery: carriers with at least one shipment.
-- EXISTS form:
SELECT carrier_id,carrier_name FROM carriers c
WHERE EXISTS (SELECT 1 FROM shipments s WHERE s.carrier_id=c.carrier_id);
-- Join rewrite:
SELECT DISTINCT c.carrier_id,c.carrier_name
FROM carriers c JOIN shipments s ON s.carrier_id=c.carrier_id;

-- Q13. Second-highest distinct shipping cost per hub (nested subquery).
SELECT h.hub_id,h.hub_name,
       (SELECT MAX(s1.shipping_cost)
        FROM shipments s1
        WHERE s1.origin_hub_id=h.hub_id
          AND s1.shipping_cost < (
            SELECT MAX(s2.shipping_cost)
            FROM shipments s2 WHERE s2.origin_hub_id=h.hub_id
          )
       ) AS second_highest_cost
FROM hubs h;
