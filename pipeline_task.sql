USE SCHEMA FINOPS_BI.FINOPS_BI_OPERATIONS;

-- Practice tables and stream
CREATE OR REPLACE TABLE INVOICES_INCOMING LIKE RAW_INVOICES;
CREATE OR REPLACE TABLE FACT_INVOICES CLONE RAW_INVOICES;
CREATE OR REPLACE STREAM INVOICES_STREAM ON TABLE INVOICES_INCOMING;

-- Task that merges new rows
CREATE OR REPLACE TASK MERGE_INVOICES_TASK
  WAREHOUSE = COMPUTE_WH
  SCHEDULE = '60 MINUTE'
  WHEN SYSTEM$STREAM_HAS_DATA('INVOICES_STREAM')
AS
MERGE INTO FACT_INVOICES f
USING INVOICES_STREAM s
ON f.invoice_number = s.invoice_number
WHEN MATCHED THEN UPDATE SET
  f.invoice_amount = s.invoice_amount
WHEN NOT MATCHED THEN INSERT VALUES
  (s.country_code, s.customer_id, s.paperless_date, s.invoice_number,
   s.invoice_date, s.due_date, s.invoice_amount, s.disputed,
   s.settled_date, s.paperless_bill, s.days_to_settle, s.days_late);

-- Test: add one invoice and run the task
INSERT INTO INVOICES_INCOMING VALUES
('391','TEST-003','2013-04-06','999999997','2013-12-10','2014-01-09',
 90.00,'No','2013-12-28','Electronic',18,0);

EXECUTE TASK MERGE_INVOICES_TASK;
