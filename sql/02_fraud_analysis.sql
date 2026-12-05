-- Credit Card Fraud Analysis | Phase 4 - Corrected Queries
-- Database: cc_fraud_analysis | Table: creditcard_prepared
-- Queries are read-only; execute one statement at a time.
USE cc_fraud_analysis;

-- 36 | Overall fraud rate
SELECT
    COUNT(*) AS total_transactions,
    SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) AS fraud_transactions,
    ROUND(SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
          / COUNT(*) * 100, 3) AS fraud_rate_pct
FROM creditcard_prepared;

-- 37 | Fraud count and value by class
SELECT
    Class,
    COUNT(*) AS transaction_count,
    ROUND(SUM(Amount), 2) AS total_amount
FROM creditcard_prepared
GROUP BY Class;

-- 38 | Mean, minimum and maximum by class
SELECT
    Class,
    ROUND(AVG(Amount), 2) AS avg_amount,
    ROUND(MIN(Amount), 2) AS min_amount,
    ROUND(MAX(Amount), 2) AS max_amount
FROM creditcard_prepared
GROUP BY Class;

-- 40 | Median by class (CTE and window functions)
WITH row_table AS (
    SELECT
        Class, Amount,
        ROW_NUMBER() OVER (
            PARTITION BY Class ORDER BY Amount
        ) AS row_num,
        COUNT(*) OVER (PARTITION BY Class) AS total_rows
    FROM creditcard_prepared
)
SELECT Class,
       ROUND(AVG(Amount), 2) AS median_amount
FROM row_table
WHERE row_num BETWEEN FLOOR((total_rows + 1) / 2)
                  AND FLOOR((total_rows + 2) / 2)
GROUP BY Class;

-- 42 | Fraud count and rate by amount category
WITH amount_bands AS (
    SELECT
        CASE
            WHEN Amount < 10 THEN 'Low'
            WHEN Amount >= 10 AND Amount < 100 THEN 'Medium'
            WHEN Amount >= 100 AND Amount < 1000 THEN 'High'
            ELSE 'Very High'
        END AS category,
        Class, Amount
    FROM creditcard_prepared
)
SELECT category,
       COUNT(*) AS total_transactions,
       SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) AS fraud_transactions,
       ROUND(SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
             / COUNT(*) * 100, 3) AS fraud_rate_pct
FROM amount_bands
GROUP BY category
ORDER BY fraud_rate_pct DESC;

-- 43 | Fraud count share and fraud value share
WITH category_fraud AS (
    SELECT
        CASE
            WHEN Amount < 10 THEN 'Low'
            WHEN Amount >= 10 AND Amount < 100 THEN 'Medium'
            WHEN Amount >= 100 AND Amount < 1000 THEN 'High'
            ELSE 'Very High'
        END AS category,
        COUNT(*) AS total_transactions,
        SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) AS fraud_transactions,
        ROUND(SUM(CASE WHEN Class = 1 THEN Amount ELSE 0 END), 2)
            AS fraud_value
    FROM creditcard_prepared
    GROUP BY category
)
SELECT *,
       ROUND(fraud_value / SUM(fraud_value) OVER() * 100, 2)
           AS fraud_value_pct,
       ROUND(fraud_transactions / SUM(fraud_transactions) OVER() * 100, 2)
           AS fraud_category_pct
FROM category_fraud
ORDER BY fraud_value_pct DESC;

-- 45 | Fraud activity by elapsed hour
SELECT
    FLOOR(Time / 3600) AS time_category_hr,
    COUNT(*) AS total_transactions,
    SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) AS fraud_transactions,
    ROUND(SUM(CASE WHEN Class = 1 THEN Amount ELSE 0 END), 2)
        AS fraud_values,
    ROUND(SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
          / COUNT(*) * 100, 3) AS fraud_rate_pct
FROM creditcard_prepared
GROUP BY time_category_hr
ORDER BY fraud_transactions DESC;

-- 47 | Fraud activity by elapsed 24-hour period
SELECT
    FLOOR(Time / 86400) + 1 AS time_category_day,
    COUNT(*) AS total_transactions,
    SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) AS fraud_transactions,
    ROUND(SUM(CASE WHEN Class = 1 THEN Amount ELSE 0 END), 2)
        AS fraud_values,
    ROUND(SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
          / COUNT(*) * 100, 3) AS fraud_rate_pct
FROM creditcard_prepared
GROUP BY time_category_day
ORDER BY time_category_day;

-- 49 | Duplicate sensitivity (read-only)
WITH distinct_table AS (
    SELECT DISTINCT *
    FROM creditcard_prepared
),
original_table AS (
    SELECT
        COUNT(*) AS original_transaction,
        ROUND(SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
              / COUNT(*) * 100, 3) AS ori_fraud_rate_pct
    FROM creditcard_prepared
),
distinct_cal AS (
    SELECT
        COUNT(*) AS distinct_transaction,
        ROUND(SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
              / COUNT(*) * 100, 3) AS dis_fraud_rate_pct
    FROM distinct_table
)
SELECT o.original_transaction, d.distinct_transaction,
       o.ori_fraud_rate_pct, d.dis_fraud_rate_pct
FROM original_table AS o
CROSS JOIN distinct_cal AS d;

