-- FinTrust 360 | MySQL 8.0 | fictional training data
CREATE DATABASE IF NOT EXISTS fintrust_360;
USE fintrust_360;
CREATE TABLE IF NOT EXISTS complaints (
 complaint_id VARCHAR(30) PRIMARY KEY,
 date_received DATE NOT NULL,
 financial_product VARCHAR(100), issue_category VARCHAR(100),
 issue_detail VARCHAR(150), company_name VARCHAR(100), state VARCHAR(30),
 submission_channel VARCHAR(50), response_due_date DATE,
 date_company_responded DATE NULL, response_status VARCHAR(20),
 company_response VARCHAR(100), timely_response VARCHAR(10) NULL,
 short_complaint_summary TEXT, response_time_days INT NULL
) DEFAULT CHARSET=utf8mb4;
-- Import cleaned_complaints.csv before running the queries below.
-- Optional bulk import: enable LOCAL INFILE only for a trusted local server/client.
-- Change path to your CSV. Run once on an empty table.
/*
LOAD DATA LOCAL INFILE 'C:/path/cleaned_complaints.csv'
INTO TABLE complaints CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"'
LINES TERMINATED BY '\r\n' IGNORE 1 LINES
(complaint_id,date_received,financial_product,issue_category,issue_detail,
 company_name,state,submission_channel,response_due_date,@responded,response_status,
 company_response,@timely,short_complaint_summary,@days)
SET date_company_responded=NULLIF(@responded,''),
 timely_response=NULLIF(@timely,''),response_time_days=NULLIF(@days,'');
*/
-- Q1: Count all unique complaints (primary key prevents duplicate IDs).
SELECT COUNT(*) AS total_complaints FROM complaints;
-- Q2: Group by received month, not response month. Last month is partial.
SELECT DATE_FORMAT(date_received,'%Y-%m') AS complaint_month, COUNT(*) AS total
FROM complaints GROUP BY complaint_month ORDER BY complaint_month;
-- Q3: Product volume and share of all complaints.
SELECT financial_product, COUNT(*) AS total,
 ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM complaints),2) AS share_pct
FROM complaints GROUP BY financial_product ORDER BY total DESC, financial_product;
-- Q4: Most frequent issue categories.
SELECT issue_category, COUNT(*) AS total FROM complaints
GROUP BY issue_category ORDER BY total DESC, issue_category;
-- Q5: Company complaint volume; not a size-adjusted performance metric.
SELECT company_name, COUNT(*) AS total FROM complaints
GROUP BY company_name ORDER BY total DESC, company_name;
-- Q6: Geographic distribution; retain Unknown as a separate category.
SELECT state, COUNT(*) AS total FROM complaints GROUP BY state ORDER BY total DESC,state;
-- Q7: Timely percentage among closed complaints with known Yes/No flags.
SELECT COUNT(*) AS eligible_closed,
 SUM(CASE WHEN timely_response='Yes' THEN 1 ELSE 0 END) AS timely,
 SUM(CASE WHEN timely_response='No' THEN 1 ELSE 0 END) AS late,
 ROUND(100.0*AVG(CASE WHEN timely_response='Yes' THEN 1.0 ELSE 0.0 END),2) AS timely_pct
FROM complaints WHERE response_status='Closed' AND timely_response IN ('Yes','No');
-- Q8: Mean calendar days from receipt to response, closed only.
SELECT ROUND(AVG(DATEDIFF(date_company_responded,date_received)),2) AS avg_response_days
FROM complaints WHERE response_status='Closed' AND date_company_responded>=date_received;
-- Q9: Status counts for dashboard cards.
SELECT response_status, COUNT(*) AS total FROM complaints GROUP BY response_status;
-- Q10: Company response rates; include denominators for context.
SELECT company_name, COUNT(*) AS eligible_closed,
 SUM(CASE WHEN timely_response='Yes' THEN 1 ELSE 0 END) AS timely,
 ROUND(100.0*AVG(CASE WHEN timely_response='Yes' THEN 1.0 ELSE 0.0 END),2) AS timely_pct
FROM complaints WHERE response_status='Closed' AND timely_response IN ('Yes','No')
GROUP BY company_name ORDER BY timely_pct DESC,company_name;
-- Q11: Average response days by product, closed only.
SELECT financial_product, ROUND(AVG(DATEDIFF(date_company_responded,date_received)),2) AS avg_days
FROM complaints WHERE response_status='Closed' AND date_company_responded>=date_received
GROUP BY financial_product ORDER BY avg_days DESC;
-- Q12: Open backlog by product.
SELECT financial_product, COUNT(*) AS open_complaints FROM complaints
WHERE response_status='Open' GROUP BY financial_product ORDER BY open_complaints DESC;
-- Additional validation: expect zero exceptions.
SELECT COUNT(*) AS invalid_records FROM complaints WHERE
 response_due_date IS NULL OR response_due_date<date_received OR response_status IS NULL
 OR response_status NOT IN ('Open','Closed')
 OR (response_status='Open' AND (date_company_responded IS NOT NULL OR NULLIF(timely_response,'') IS NOT NULL OR response_time_days IS NOT NULL))
 OR (response_status='Closed' AND (date_company_responded IS NULL OR date_company_responded<date_received OR timely_response IS NULL OR timely_response NOT IN ('Yes','No') OR timely_response<>CASE WHEN date_company_responded<=response_due_date THEN 'Yes' ELSE 'No' END OR response_time_days IS NULL OR response_time_days<>DATEDIFF(date_company_responded,date_received)));
