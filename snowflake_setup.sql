-- 1. Database, schema and stage
CREATE DATABASE IF NOT EXISTS FINOPS_BI;
CREATE SCHEMA IF NOT EXISTS FINOPS_BI.OPERATIONS;
USE SCHEMA FINOPS_BI.OPERATIONS;
CREATE STAGE IF NOT EXISTS STG_FINOPS_LANDING
  ENCRYPTION = (TYPE = 'SNOWFLAKE_SSE');

-- 2. Table
CREATE OR REPLACE TABLE RAW_INVOICES (
  country_code VARCHAR, customer_id VARCHAR, paperless_date DATE,
  invoice_number VARCHAR, invoice_date DATE, due_date DATE,
  invoice_amount NUMBER(10,2), disputed VARCHAR, settled_date DATE,
  paperless_bill VARCHAR, days_to_settle INTEGER, days_late INTEGER
);

-- 3. Upload the CSV to the stage, then load it
COPY INTO RAW_INVOICES
FROM @STG_FINOPS_LANDING
FILE_FORMAT = (TYPE = 'CSV' SKIP_HEADER = 1 DATE_FORMAT = 'MM/DD/YYYY');

-- 4. Late payments by dispute status
SELECT disputed,
       COUNT(*) AS total_invoices,
       COUNT_IF(days_late > 0) AS late_invoices,
       ROUND(COUNT_IF(days_late > 0) * 100.0 / COUNT(*), 1) AS late_percentage
FROM RAW_INVOICES
GROUP BY disputed;
