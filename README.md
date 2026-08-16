# Bank Customer Churn Analysis & Data Pipeline

A comprehensive, end-to-end Data Engineering and Business Intelligence project focused on analyzing retail bank customer churn. This project implements a full data pipeline—from exploratory data analysis and data cleaning in Python to relational database management in MySQL, automated ETL processing in KNIME, and interactive executive reporting in Power BI.

---

## 📌 Business Problem

Customer retention is a critical driver of profitability in retail banking. Acquiring new customers can cost up to 5 times more than retaining existing ones. 

**Objective:** Analyze customer demographics, financial activity, and product usage patterns to identify key drivers of churn and provide actionable business recommendations to improve customer retention.

---

## 🛠️ Tech Stack & Tools

* **Programming / Analytics:** Python (Pandas)
* **Database Management:** MySQL 
* **ETL Pipeline:** KNIME Analytics Platform
* **Business Intelligence:** Power BI (DAX, Interactive Reporting)
* **Version Control:** Git & GitHub

---

## 📁 Repository Structure

```text
├── data/
│   ├── Bank_Customer_Churn.csv       # Raw Dataset
│   └── cleaned_bank_churn.csv        # Processed & Cleaned Dataset
├── python/
│   └── bank_churn_cleaning.ipynb     # Pandas Cleaning & Exploration Notebook
├── sql/
│   └── bank_churn_queries.sql        # Analytical SQL Queries (GROUP BY, HAVING, JOINs)
├── knime/
│   └── Bank_Churn_ETL_Pipeline.knwf  # KNIME Automated Workflow File
├── powerbi/
│   └── Bank_Churn_Dashboard.pbix     # Interactive Power BI Report
├── screenshots/
│   ├── sql_query_result.png             # SQL Query Output Screenshots
│   ├── knime_workflow.png            # KNIME Workflow Canvas
│   └── powerbi_Dashboard.png         # Power BI Dashboard View
└── README.md                         # Project Documentation
