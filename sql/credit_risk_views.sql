-- Credit Risk & Loan Default Analytics
-- Run in database: credit_risk_analysis
-- Expected base table: public.credit_risk
-- Target: default_payment_next_month (0 = no default, 1 = default)

CREATE OR REPLACE VIEW vw_overall_default AS
SELECT
    COUNT(*) AS total_customers,
    SUM(default_payment_next_month) AS defaulted_customers,
    COUNT(*) - SUM(default_payment_next_month) AS non_defaulted_customers,
    ROUND(AVG(default_payment_next_month::NUMERIC) * 100, 2) AS default_rate
FROM public.credit_risk;

CREATE OR REPLACE VIEW vw_default_by_gender AS
SELECT
    CASE
        WHEN sex = 1 THEN 'Male'
        WHEN sex = 2 THEN 'Female'
        ELSE 'Unknown'
    END AS gender,
    COUNT(*) AS total_customers,
    SUM(default_payment_next_month) AS defaulted_customers,
    ROUND(AVG(default_payment_next_month::NUMERIC) * 100, 2) AS default_rate
FROM public.credit_risk
GROUP BY sex;

CREATE OR REPLACE VIEW vw_default_by_age AS
SELECT
    CASE
        WHEN age BETWEEN 20 AND 29 THEN '20-29'
        WHEN age BETWEEN 30 AND 39 THEN '30-39'
        WHEN age BETWEEN 40 AND 49 THEN '40-49'
        WHEN age BETWEEN 50 AND 59 THEN '50-59'
        ELSE '60+'
    END AS age_group,
    COUNT(*) AS total_customers,
    SUM(default_payment_next_month) AS defaulted_customers,
    ROUND(AVG(default_payment_next_month::NUMERIC) * 100, 2) AS default_rate
FROM public.credit_risk
GROUP BY 1
ORDER BY 1;

CREATE OR REPLACE VIEW vw_default_by_credit_limit AS
SELECT
    CASE
        WHEN limit_bal < 50000 THEN 'Below 50K'
        WHEN limit_bal < 100000 THEN '50K-99K'
        WHEN limit_bal < 200000 THEN '100K-199K'
        WHEN limit_bal < 500000 THEN '200K-499K'
        ELSE '500K+'
    END AS credit_limit_group,
    COUNT(*) AS total_customers,
    SUM(default_payment_next_month) AS defaulted_customers,
    ROUND(AVG(default_payment_next_month::NUMERIC) * 100, 2) AS default_rate
FROM public.credit_risk
GROUP BY 1
ORDER BY MIN(limit_bal);

CREATE OR REPLACE VIEW vw_default_by_repayment_status AS
SELECT
    pay_0 AS repayment_status,
    COUNT(*) AS total_customers,
    SUM(default_payment_next_month) AS defaulted_customers,
    ROUND(AVG(default_payment_next_month::NUMERIC) * 100, 2) AS default_rate
FROM public.credit_risk
GROUP BY pay_0
ORDER BY pay_0;

-- Quick validation:
SELECT * FROM vw_overall_default;
SELECT * FROM vw_default_by_gender;
SELECT * FROM vw_default_by_age;
SELECT * FROM vw_default_by_credit_limit;
SELECT * FROM vw_default_by_repayment_status;
