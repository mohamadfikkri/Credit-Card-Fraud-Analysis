# Credit Card Fraud Analysis | SQL & Python

## Project Overview

This project analyzes credit card transaction data to identify fraud patterns, evaluate transaction amount distributions, and investigate fraudulent activity across different transaction categories and elapsed time periods.

The analysis combines **MySQL, Python, Pandas, Matplotlib, and Seaborn** to perform data validation, exploratory data analysis (EDA), statistical analysis, and visualization.

The primary objective is to generate actionable insights that can support fraud monitoring and risk-based transaction prioritization.

## Business Problem

Credit card fraud presents a financial and operational challenge for payment service providers and financial institutions.

One of the main difficulties in fraud analysis is the highly imbalanced distribution of fraudulent and legitimate transactions.

This project addresses three key questions:

1. How frequently does fraud occur within the dataset?
2. How do fraudulent transactions differ across transaction amount categories?
3. Which transaction categories and elapsed time periods demonstrate higher fraud activity or financial exposure?

## Dataset

**Source:** [Credit Card Fraud Detection — Kaggle (ULB)](https://www.kaggle.com/datasets/mlg-ulb/creditcardfraud)

The dataset contains **284,807 transactions**, including:

- **284,315 legitimate transactions**
- **492 fraudulent transactions**
- **31 columns**, including Time, Amount, Class, and 28 anonymized PCA features (V1–V28)

The `Class` column identifies the transaction type:

- `0` — Legitimate
- `1` — Fraudulent

The `Time` column represents elapsed seconds from the first recorded transaction, rather than actual clock time.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data preparation and exploratory analysis |
| Pandas & NumPy | Data manipulation and statistical calculations |
| MySQL | Data validation and fraud analysis queries |
| Matplotlib & Seaborn | Data visualization |
| Jupyter Notebook | Analytical documentation and execution |
| VS Code | Project development |

## Data Analysis Process

The project follows a structured analytical workflow.

### 1. Data Exploration

- Inspected dataset structure, column types, and transaction counts.
- Checked missing values, duplicate records, and invalid transaction values.
- Examined transaction amount and elapsed time statistics.

### 2. Data Preparation

- Retained duplicate records to preserve the original transaction distribution.
- Retained zero-amount transactions.
- Validated the dataset before exporting the prepared CSV file.

### 3. MySQL Data Validation

- Imported the prepared dataset into MySQL.
- Verified transaction counts by classification.
- Validated numerical statistics and missing values.
- Checked all 28 anonymized PCA feature columns.

### 4. SQL Fraud Analysis

- Calculated overall fraud prevalence.
- Compared transaction amounts across legitimate and fraudulent classes.
- Calculated median transaction amounts using CTEs and window functions.
- Analyzed fraud rates and fraudulent transaction values by amount category.
- Examined hourly and daily fraud patterns using elapsed transaction time.
- Evaluated the influence of identical records on fraud-rate calculations.

### 5. Python Exploratory Data Analysis

- Analyzed class imbalance.
- Compared descriptive statistics and transaction amount distributions.
- Examined skewness, quantiles, and IQR-based outliers.
- Calculated fraud rates across transaction amount categories.

### 6. Data Visualization

Created seven visualizations to communicate transaction patterns and fraud-related findings.

### 7. Business Insights and Recommendations

Interpreted the analytical results to identify transaction categories requiring different monitoring priorities.

---

## Key Findings

### 1. Fraud is highly imbalanced

Only **492 out of 284,807 transactions (0.173%)** are fraudulent.

This imbalance highlights why overall accuracy alone would be an inadequate measure for evaluating a fraud-detection model.

### 2. Fraud frequency differs from financial exposure

| Amount category | Fraud cases | Fraud rate | Share of fraud cases | Share of fraud value |
|---|---:|---:|---:|---:|
| Low (<10) | 249 | 0.256% | 50.61% | 0.76% |
| Medium (10–<100) | 113 | 0.087% | 22.97% | 10.91% |
| High (100–<1000) | 121 | 0.223% | 24.59% | 66.31% |
| Very High (≥1000) | 9 | 0.293% | 1.83% | 22.02% |

Low-value transactions account for the largest share of fraudulent cases, while High and Very High transaction categories contribute most of the fraudulent transaction value.

### 3. Transaction amount distributions differ by class

The median legitimate transaction amount is **22.00**, compared with **9.25** for fraudulent transactions.

However, the mean fraudulent transaction amount is higher than the mean legitimate transaction amount, indicating the influence of larger fraudulent transactions.

### 4. Fraud activity varies across elapsed time

Fraudulent transaction counts and rates vary across the observed elapsed-hour periods.

The dataset covers approximately two days, so these patterns should not be interpreted as long-term behavior or actual time-of-day trends.

---

## Data Visualizations

### 1. Transaction Class Distribution

![Transaction Class Distribution](outputs/figures/01_class_distribution_log.png)

### 2. Transaction Amount Distribution by Class

![Transaction Amount Boxplot](outputs/figures/02_transaction_amount_boxplot.png)

### 3. Fraud Rate by Transaction Amount Category

![Fraud Rate by Amount Category](outputs/figures/03_fraud_rate_by_amount_category.png)

### 4. Fraud Cases vs Fraudulent Transaction Value

![Fraud Cases vs Fraud Value](outputs/figures/04_fraud_cases_vs_fraud_value.png)

### 5. Hourly Fraud Patterns

![Hourly Fraud Patterns](outputs/figures/05_hourly_fraud_patterns.png)

### 6. Fraudulent Transaction Amount Distribution

![Fraud Amount Distribution](outputs/figures/06_fraud_amount_distribution.png)

### 7. Daily Fraud Comparison

![Daily Fraud Comparison](outputs/figures/07_daily_fraud_comparison.png)

---

## Business Recommendations

**Prioritize higher-value transactions for risk-based review.**

High and Very High amount categories contribute disproportionately to total fraudulent transaction value and may warrant stronger monitoring.

**Maintain automated monitoring of low-value transactions.**

Low-value transactions account for more than half of all fraudulent cases, despite contributing a relatively small proportion of fraudulent transaction value.

**Evaluate fraud detection using appropriate performance metrics.**

Future fraud-detection systems should consider precision, recall, and other classification metrics rather than relying solely on accuracy.

These recommendations are based on descriptive analysis and would require operational validation before deployment.

## Project Limitations

- The dataset contains approximately two days of transaction activity.
- The Time feature does not represent actual local clock time.
- Features V1–V28 are anonymized, limiting business-level interpretation.
- The dataset does not provide customer or account identifiers.
- Transaction amounts do not represent confirmed realized financial losses.
- No predictive machine-learning model was developed in this project.

## Project Structure

```text
Credit_Card_Fraud_Analysis/
├── data/
│   ├── creditcard.csv
│   └── creditcard_prepared.csv
├── notebooks/
│   ├── 01_data_exploration.ipynb
│   ├── 02_fraud_eda.ipynb
│   └── 03_fraud_visualization.ipynb
├── sql/
│   ├── 01_database_validation.sql
│   └── 02_fraud_analysis.sql
├── outputs/
│   ├── figures/
│   └── reports/
│       └── Credit_Card_Fraud_Analysis_Phase_7_Analytical_Report.pdf
├── requirements.txt
├── .gitignore
└── README.md
```

**Note:** The CSV datasets are excluded from the GitHub repository. Download the original dataset from Kaggle to reproduce the analysis.

## How to Reproduce the Analysis

1. Clone or download this repository.
2. Install the Python dependencies using `pip install -r requirements.txt`.
3. Download `creditcard.csv` from the Kaggle dataset source and place it in the `data/` directory.
4. Run `01_data_exploration.ipynb` to validate and prepare the dataset.
5. Import `creditcard_prepared.csv` into a MySQL database named `cc_fraud_analysis`, using the table name `creditcard_prepared`.
6. Execute the SQL validation and analytical queries in the `sql/` directory.
7. Run `02_fraud_eda.ipynb` and `03_fraud_visualization.ipynb` in sequence.

## Conclusion

This project demonstrates an end-to-end descriptive data analysis workflow combining SQL and Python.

The analysis shows that fraudulent transaction frequency and fraudulent transaction value can reveal different risk patterns. Understanding both dimensions is important when developing transaction monitoring strategies.

The project also demonstrates practical skills in data validation, SQL querying, exploratory data analysis, visualization, and business-oriented analytical reporting.

---

*Portfolio Project — Credit Card Fraud Analysis | SQL & Python*