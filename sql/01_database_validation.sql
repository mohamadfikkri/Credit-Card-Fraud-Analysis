
-- ============================================================
-- CREDIT CARD FRAUD ANALYSIS
-- Phase 3: MySQL Data Validation
-- Database: cc_fraud_analysis
-- Table: creditcard_prepared
-- Purpose: Validate imported transaction data against Python
-- All queries are read-only.
-- ============================================================


-- 01 | Inspect imported transaction records
-- Display all columns and records for initial inspection.
SELECT *
FROM creditcard_prepared;


-- 02 | Validate transaction counts by fraud classification
-- Class 0 = Legitimate; Class 1 = Fraudulent.
-- Expected: 284315 legitimate and 492 fraudulent transactions.
SELECT Class, COUNT(*) AS total_transactions
FROM creditcard_prepared
GROUP BY Class;


-- 03 | Validate transaction amount statistics
-- Compare minimum, maximum and average amounts with Python.
SELECT MIN(amount) AS min_amount, MAX(amount) AS max_amount, AVG(amount) AS avg_amount
FROM creditcard_prepared;


-- 04 | Validate transaction time values
-- Check the minimum, maximum and number of negative Time values.
-- Time represents elapsed seconds since the first transaction.
SELECT MIN(Time) AS min_time, MAX(time) AS max_time,
SUM(CASE WHEN time < 0 THEN 1 ELSE 0 END) AS negative_time
FROM creditcard_prepared;


-- 05 | Check NULL values in key transaction columns
-- Validate Time, Amount and Class after CSV import.
-- SUM(CASE WHEN ...) counts rows with missing values.
-- Expected: 0 NULL values in each column.
SELECT
SUM(CASE WHEN Time IS NULL THEN 1 ELSE 0 END) AS null_time,
SUM(CASE WHEN Amount IS NULL THEN 1 ELSE 0 END) AS null_amount,
SUM(CASE WHEN Class IS NULL THEN 1 ELSE 0 END) AS null_class
FROM creditcard_prepared;


-- 06 | Check NULL values in anonymized PCA features
-- Validate all features from V1 through V28.
-- COUNT(*) counts all rows.
-- COUNT(column) counts only non-NULL values.
-- Their difference gives the number of NULL values.
-- Expected: 0 NULL values across all 28 features.
SELECT
COUNT(*) - COUNT(V1) AS null_v1,
COUNT(*) - COUNT(V2) AS null_v2,
COUNT(*) - COUNT(V3) AS null_v3,
COUNT(*) - COUNT(V4) AS null_v4,
COUNT(*) - COUNT(V5) AS null_v5,
COUNT(*) - COUNT(V6) AS null_v6,
COUNT(*) - COUNT(V7) AS null_v7,
COUNT(*) - COUNT(V8) AS null_v8,
COUNT(*) - COUNT(V9) AS null_v9,
COUNT(*) - COUNT(V10) AS null_v10,
COUNT(*) - COUNT(V11) AS null_v11,
COUNT(*) - COUNT(V12) AS null_v12,
COUNT(*) - COUNT(V13) AS null_v13,
COUNT(*) - COUNT(V14) AS null_v14,
COUNT(*) - COUNT(V15) AS null_v15,
COUNT(*) - COUNT(V16) AS null_v16,
COUNT(*) - COUNT(V17) AS null_v17,
COUNT(*) - COUNT(V18) AS null_v18,
COUNT(*) - COUNT(V19) AS null_v19,
COUNT(*) - COUNT(V20) AS null_v20,
COUNT(*) - COUNT(V21) AS null_v21,
COUNT(*) - COUNT(V22) AS null_v22,
COUNT(*) - COUNT(V23) AS null_v23,
COUNT(*) - COUNT(V24) AS null_v24,
COUNT(*) - COUNT(V25) AS null_v25,
COUNT(*) - COUNT(V26) AS null_v26,
COUNT(*) - COUNT(V27) AS null_v27,
COUNT(*) - COUNT(V28) AS null_v28
FROM creditcard_prepared;
