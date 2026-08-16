CREATE database bank_db;
USE bank_db; 

SELECT * FROM cleaned_bank_churn LIMIT 10;
SELECT 
    country,
    COUNT(customer_id) AS total_customers,
    SUM(churn) AS total_churned,
    ROUND(AVG(churn) * 100, 2) AS churn_rate_pct,
    ROUND(AVG(balance), 2) AS avg_balance
FROM cleaned_bank_churn
GROUP BY country
ORDER BY churn_rate_pct DESC;


SELECT 
    COUNT(customer_id) AS total_inactive_customers,
    ROUND(AVG(balance), 2) AS avg_inactive_balance,
    ROUND(SUM(balance), 2) AS total_inactive_capital
FROM cleaned_bank_churn
WHERE member_status = 'Inactive';

SELECT 
    credit_category,
    COUNT(customer_id) AS total_customers,
    SUM(churn) AS total_churned,
    ROUND(AVG(churn) * 100, 2) AS churn_rate_pct
FROM cleaned_bank_churn
GROUP BY credit_category
HAVING COUNT(customer_id) >= 500 AND AVG(churn) > 0.20
ORDER BY churn_rate_pct DESC;

SELECT 
    products_number,
    COUNT(customer_id) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn) * 100, 2) AS churn_rate_pct
FROM cleaned_bank_churn
GROUP BY products_number
ORDER BY products_number ASC;


-- Step A: Demographics Table Banayein
CREATE TABLE customer_demographics AS
SELECT customer_id, country, gender, age, credit_score, credit_category
FROM cleaned_bank_churn;

-- Step B: Financial Details Table Banayein
CREATE TABLE customer_financials AS
SELECT customer_id, tenure, balance, products_number, credit_card, member_status, estimated_salary, churn, churn_label
FROM cleaned_bank_churn;


-- Step C: INNER JOIN Query Execute Karein
SELECT 
    d.country,
    d.credit_category,
    COUNT(f.customer_id) AS total_customers,
    SUM(f.churn) AS total_churned,
    ROUND(AVG(f.balance), 2) AS avg_balance
FROM customer_demographics d
INNER JOIN customer_financials f 
    ON d.customer_id = f.customer_id
WHERE d.credit_score >= 600
GROUP BY d.country, d.credit_category
ORDER BY avg_balance DESC;

