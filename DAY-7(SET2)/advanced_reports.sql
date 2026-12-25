USE day7_bank;

-- Q1. Loans with more than three overdue unpaid instalments.
SELECT l.loan_id,c.customer_name,b.branch_name,COUNT(*) AS overdue_instalments
FROM loans l
JOIN customers c ON c.customer_id=l.customer_id
JOIN branches b ON b.branch_id=l.branch_id
JOIN loan_installments i ON i.loan_id=l.loan_id
WHERE i.due_date<CURDATE() AND i.paid_date IS NULL
GROUP BY l.loan_id,c.customer_name,b.branch_name
HAVING COUNT(*)>3;

-- Q2. Customers holding loans in more than one branch.
SELECT c.customer_id,c.customer_name,COUNT(DISTINCT l.branch_id) AS branch_count
FROM customers c JOIN loans l ON l.customer_id=c.customer_id
GROUP BY c.customer_id,c.customer_name
HAVING COUNT(DISTINCT l.branch_id)>1;

-- Q3. Guarantors who are also borrowers (self join through customer identity).
SELECT DISTINCT g.guarantor_customer_id,c.customer_name,
       gl.loan_id AS guaranteed_loan,bl.loan_id AS own_loan
FROM guarantors g
JOIN customers c ON c.customer_id=g.guarantor_customer_id
JOIN loans gl ON gl.loan_id=g.loan_id
JOIN loans bl ON bl.customer_id=g.guarantor_customer_id;

-- Q4. Branches with no loans (LEFT JOIN).
SELECT b.branch_id,b.branch_name
FROM branches b LEFT JOIN loans l ON l.branch_id=b.branch_id
WHERE l.loan_id IS NULL;

-- Q5. Loan details with customer and branch.
SELECT l.loan_id,c.customer_name,b.branch_name,l.principal
FROM loans l
JOIN customers c ON c.customer_id=l.customer_id
JOIN branches b ON b.branch_id=l.branch_id;

-- Q6. Repayment totals for every loan, including loans with no repayments.
SELECT l.loan_id,COALESCE(SUM(r.amount),0) AS total_repaid
FROM loans l LEFT JOIN repayments r ON r.loan_id=l.loan_id
GROUP BY l.loan_id;

-- Q7. Customers whose total loan exposure exceeds their branch average (correlated subquery).
SELECT c.customer_id,c.customer_name,l.branch_id,SUM(l.principal) AS exposure
FROM customers c JOIN loans l ON l.customer_id=c.customer_id
GROUP BY c.customer_id,c.customer_name,l.branch_id
HAVING SUM(l.principal) > (
  SELECT AVG(branch_customer_exposure)
  FROM (
    SELECT SUM(l2.principal) AS branch_customer_exposure
    FROM loans l2
    WHERE l2.branch_id=l.branch_id
    GROUP BY l2.customer_id
  ) AS branch_exposures
);

-- Q8. Uncorrelated subquery: customers whose total exposure is above the overall average customer exposure.
SELECT c.customer_id,c.customer_name,SUM(l.principal) AS total_exposure
FROM customers c JOIN loans l ON l.customer_id=c.customer_id
GROUP BY c.customer_id,c.customer_name
HAVING SUM(l.principal) > (
  SELECT AVG(customer_total)
  FROM (
    SELECT SUM(principal) AS customer_total
    FROM loans GROUP BY customer_id
  ) AS totals
);

-- Q9. Customers with a loan but no repayment in the last 60 days (EXISTS + NOT EXISTS).
SELECT DISTINCT c.customer_id,c.customer_name
FROM customers c
WHERE EXISTS (SELECT 1 FROM loans l WHERE l.customer_id=c.customer_id)
  AND NOT EXISTS (
    SELECT 1 FROM loans l
    JOIN repayments r ON r.loan_id=l.loan_id
    WHERE l.customer_id=c.customer_id
      AND r.repayment_date>=CURDATE()-INTERVAL 60 DAY
  );

-- Q10. Branches whose highest loan is greater than the average of all branch maximums.
SELECT b.branch_id,b.branch_name,MAX(l.principal) AS highest_loan
FROM branches b JOIN loans l ON l.branch_id=b.branch_id
GROUP BY b.branch_id,b.branch_name
HAVING MAX(l.principal) > (
  SELECT AVG(branch_maximum)
  FROM (
    SELECT MAX(principal) AS branch_maximum
    FROM loans GROUP BY branch_id
  ) AS branch_maxima
);

-- Q11. Loans with their guarantor names.
SELECT l.loan_id,c.customer_name AS borrower,gc.customer_name AS guarantor
FROM loans l
JOIN customers c ON c.customer_id=l.customer_id
LEFT JOIN guarantors g ON g.loan_id=l.loan_id
LEFT JOIN customers gc ON gc.customer_id=g.guarantor_customer_id;
