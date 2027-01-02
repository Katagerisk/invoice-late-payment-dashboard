# Invoice Late Payment Dashboard
A learning project using Snowflake, SQL and Power BI.

![Dashboard](Dashboard.png)

## Data
[IBM Late Payment Histories (Kaggle)](https://www.kaggle.com/datasets/hhenry/finance-factoring-ibm-late-payment-histories)

## Steps
1. Uploaded the CSV to a Snowflake stage
2. Loaded it into a table with COPY INTO
3. Imported the table into Power BI and created DAX measures

## Findings
- 35.6% of 2,466 invoices were paid late
- Disputed invoices were late far more often: 68% vs 26%
- The late rate generally fell, but rose again at the end

## Late payers
![Late payers](Late_Payers.png)

The top five customers by amount paid late account for 8,484.42 across 114 late invoices.

## Streamlit app
![Streamlit app](streamlit_app.png)

A small app in Snowflake that shows total and late invoices by dispute status.
