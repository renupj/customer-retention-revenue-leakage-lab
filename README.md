# Customer Retention & Revenue Leakage Lab

**Portfolio case study | SQL + Python + Excel | Simulated data**

## Business problem
A retail business wants to understand why customers do not return and where transaction value may be eroded by discounts, refunds and cancellations. This project builds a diagnostic workflow to identify patterns and propose measurable tests. It is not just a dashboard exercise: the core outputs are customer-level retention indicators, category/channel diagnostics, testable business hypotheses and a measurement plan.

## Dataset and honesty statement
- 6,200 simulated transaction records, 869 synthetic customers, covering 2025.
- Generated for this portfolio case study with a fixed random seed.
- No real company, customer, or personally identifiable data is included.
- Findings describe only this synthetic dataset. They must not be represented as real business results.

## Project structure
- `data/customer_transactions_simulated.csv` — transaction data
- `data/DATA_DICTIONARY.md` — fields, definitions and limitations
- `notebooks/customer_retention_analysis.ipynb` — notebook analysis
- `notebooks/customer_retention_analysis.py` — runnable Python script
- `sql/customer_retention_analysis.sql` — MySQL 8+ analysis queries
- `powerbi/customer_retention_analysis.xlsx` — Excel workbook with transactions and analysis tables (not a Power BI `.pbix` file)
- `reports/business_findings.md` — simulated findings and interpretation
- `reports/recommendations_and_measurement.md` — business hypotheses and test design
- `reports/resume_wording.md` — honest resume wording
- `screenshots/` — analysis charts

## How to run in Google Colab
1. Upload `notebooks/customer_retention_analysis.ipynb` to Google Colab.
2. Upload `data/customer_transactions_simulated.csv` to the Colab session, or mount Google Drive and preserve the folder structure.
3. If the CSV is uploaded to the Colab root, change `DATA = Path('../data/customer_transactions_simulated.csv')` to `DATA = Path('/content/customer_transactions_simulated.csv')`.
4. Run all cells from top to bottom. Check outputs and charts.

## How to use SQL
1. Create a MySQL database.
2. Create the table using the `CREATE TABLE` statement in `sql/customer_retention_analysis.sql`.
3. Import the CSV into `customer_transactions` using MySQL Workbench's Table Data Import Wizard, mapping columns in the same order.
4. Run each query and compare the results with the Python analysis.

## Business logic
- Repeat customer: at least two completed orders in the analysis period.
- At-risk proxy: last completed purchase more than 60 days before 2025-12-31. This is not a verified churn label.
- Revenue leakage diagnostic components: discounts, refunds, cancelled gross order value. These are not automatically recoverable profit.
- Net revenue: completed order gross value less discount; refunded order gross value less discount and refund; cancelled order contributes zero.

## Key business questions
1. Which customers make a second completed purchase?
2. Which first-purchase cohorts return within 90 days?
3. Which categories/channels have higher refund or cancellation rates?
4. How much value is represented by discounts, refunds and cancelled orders?
5. What controlled tests could improve second-purchase conversion or reduce avoidable refunds?

## Limitations
No margin/COGS, campaign exposure, cancellation reason, verified churn label, consent status or customer service contact data. Cannot calculate true customer lifetime value, prove causation, or quantify recoverable profit. For real use, validate definitions and repurchase windows with business stakeholders.

## Recommended next step
Review the findings, execute the SQL in MySQL, and build any optional Power BI `.pbix` only after validating the metrics. Do not claim the workbook is a completed Power BI dashboard.
