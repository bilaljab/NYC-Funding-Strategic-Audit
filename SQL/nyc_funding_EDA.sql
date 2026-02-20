-- Data Integrity
SELECT COUNT(*) AS total_records
FROM funding_transactions;

SELECT SUM(amount) AS totl_nyc_funding
FROM funding_transactions;

SELECT mosc_id, COUNT(*) 
FROM funding_transactions
GROUP BY mosc_id
HAVING COUNT(*) > 1;

SELECT COUNT(*)
FROM funding_transactions
WHERE amount IS NULL OR amount <= 0;

SELECT MAX(amount) AS max_amount, MIN(amount) AS min_amount
FROM funding_transactions;

SELECT *
FROM funding_transactions
ORDER BY amount DESC
LIMIT 1;

-- Financial Trends

SELECT SUM(amount) AS total_funding, fiscal_year
FROM funding_transactions
GROUP BY fiscal_year
ORDER BY fiscal_year;

SELECT status, SUM(amount) AS total_funding
FROM  funding_transactions
GROUP BY  status;

SELECT fiscal_year, AVG(amount)
FROM funding_transactions
GROUP BY fiscal_year;

SELECT fiscal_year, SUM(amount)
FROM funding_transactions
WHERE fiscal_year IN (2009,2021)
GROUP BY fiscal_year; 

SELECT status, SUM(amount) AS total_amount, ROUND(SUM(amount) * 100 / (SELECT SUM(amount) FROM funding_transactions),2) AS percentage
FROM funding_transactions
GROUP BY status
ORDER BY percentage DESC;

SELECT fiscal_year, SUM(amount) AS total_amount, SUM(amount) - LAG(SUM(amount)) OVER (ORDER BY fiscal_year) AS yoy_change
FROM funding_transactions
GROUP BY fiscal_year;

-- Stakeholders

SELECT a.name, SUM(ft.amount) AS total_funding
FROM funding_transactions AS ft
JOIN agencies AS a
ON ft.agency_id = a.id
GROUP BY a.name
ORDER BY total_funding DESC
LIMIT 5;

SELECT *
FROM locations
WHERE id = 1;


SELECT o.legal_name, SUM(ft.amount) AS total_funding
FROM funding_transactions AS ft
JOIN organizations as o
ON ft.organization_id = o.id
GROUP BY o.legal_name
ORDER BY total_funding DESC
LIMIT 10;


SELECT a.name, COUNT(DISTINCT ft.program_id) AS num_programs
FROM funding_transactions AS ft
JOIN agencies AS a
ON ft.agency_id = a.id
GROUP BY a.name
ORDER BY num_programs DESC;

SELECT 
    COALESCE(l.council_district, 'Unknown') AS council_district,
    SUM(f.amount) AS total_amount
FROM funding_transactions f
JOIN locations l ON f.location_id = l.id
GROUP BY COALESCE(l.council_district, 'Unknown')
ORDER BY total_amount DESC
LIMIT 10;

SELECT SUM(amount) 
FROM funding_transactions;

SELECT SUM(f.amount) AS unknown_total
FROM funding_transactions f
JOIN locations l ON f.location_id = l.id
WHERE l.council_district IS NULL;

SELECT ROUND(SUM(total_amount) * 100 / (SELECT SUM(amount) FROM funding_transactions),2) AS top10_percentage
FROM (
	SELECT organization_id, SUM(amount) AS total_amount
    FROM funding_transactions
    GROUP BY organization_id
    ORDER BY total_amount DESC
    LIMIT 10 ) AS top10;
    
    
-- Strategic Insights

SELECT SUM(ft.amount) AS fund_amount , l.borough
FROM funding_transactions AS ft
JOIN locations AS l
ON ft.location_id = l.id
GROUP BY l.borough
ORDER BY fund_amount DESC;

SELECT SUM(ft.amount) AS fund_amount, p.program_name
FROM funding_transactions AS ft
JOIN programs AS p
ON ft.program_id = p.id
GROUP BY p.program_name
ORDER BY fund_amount DESC
LIMIT 5;

SELECT COUNT(DISTINCT ft.agency_id) AS agencies, o.legal_name
FROM funding_transactions AS ft
JOIN organizations AS o
ON ft.organization_id = o.id
GROUP BY o.legal_name
HAVING agencies > 1
ORDER BY agencies DESC;

SELECT l.borough, p.program_name, SUM(ft.amount) AS fund_amount
FROM funding_transactions AS ft
JOIN  locations AS l
ON ft.location_id = l.id
JOIN programs AS p
ON ft.program_id = p.id
GROUP BY l.borough, p.program_name
ORDER BY fund_amount DESC;

SELECT AVG(ft.amount) AS avg_fund_amount, l.council_district
FROM funding_transactions AS ft
JOIN locations AS l
ON ft.location_id = l.id
GROUP BY l.council_district
ORDER BY avg_fund_amount DESC
LIMIT 5;
