/*
  Healthcare data - business analysis queries.
  Run 01_setup_and_cleaning.sql first.
  Simple GROUP BY style queries, no window functions.
*/

USE healthcare;

-- overall summary
SELECT
    COUNT(*)                 AS total_patients,
    ROUND(AVG(age), 1)       AS avg_age,
    ROUND(AVG(bill_amount))  AS avg_bill,
    MIN(bill_amount)         AS min_bill,
    MAX(bill_amount)         AS max_bill
FROM patients;

-- patients per department
SELECT department, COUNT(*) AS patients
FROM patients
GROUP BY department
ORDER BY patients DESC;

-- total revenue per department
SELECT department, ROUND(SUM(bill_amount)) AS total_revenue
FROM patients
GROUP BY department
ORDER BY total_revenue DESC;

-- average bill per department
SELECT department, ROUND(AVG(bill_amount)) AS avg_bill
FROM patients
GROUP BY department
ORDER BY avg_bill DESC;

-- patients per diagnosis
SELECT diagnosis, COUNT(*) AS patients
FROM patients
GROUP BY diagnosis
ORDER BY patients DESC;

-- average bill per diagnosis (which conditions cost the most)
SELECT diagnosis, ROUND(AVG(bill_amount)) AS avg_bill
FROM patients
GROUP BY diagnosis
ORDER BY avg_bill DESC;

-- gender split
SELECT gender, COUNT(*) AS patients
FROM patients
GROUP BY gender
ORDER BY patients DESC;

-- patient status breakdown
SELECT status, COUNT(*) AS patients
FROM patients
GROUP BY status
ORDER BY patients DESC;

-- treatment types and their average bill
SELECT treatment, COUNT(*) AS patients, ROUND(AVG(bill_amount)) AS avg_bill
FROM patients
GROUP BY treatment
ORDER BY patients DESC;

-- patients per age group
SELECT age_group, COUNT(*) AS patients
FROM patients
GROUP BY age_group
ORDER BY patients DESC;

-- average length of stay per department (ignores the bad-date rows)
SELECT department, ROUND(AVG(length_of_stay), 1) AS avg_days
FROM patients
WHERE length_of_stay IS NOT NULL
GROUP BY department
ORDER BY avg_days DESC;

-- busiest admission months
SELECT DATE_FORMAT(admission_date, '%Y-%m') AS month, COUNT(*) AS admissions
FROM patients
GROUP BY month
ORDER BY month;
