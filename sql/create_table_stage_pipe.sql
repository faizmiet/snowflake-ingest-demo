-- Create warehouse, database, and schema
CREATE OR REPLACE WAREHOUSE demo_wh WAREHOUSE_SIZE = 'XSMALL' AUTO_SUSPEND = 60 AUTO_RESUME = TRUE;
CREATE OR REPLACE DATABASE demo_db;
CREATE OR REPLACE SCHEMA demo_db.public;

-- Create a target table
CREATE OR REPLACE TABLE emp_raw (
  emp_id INT,
  emp_name STRING,
  dept STRING,
  salary NUMBER
);

-- Create an internal stage
CREATE OR REPLACE STAGE emp_stage
  FILE_FORMAT = (TYPE = 'CSV' FIELD_OPTIONALLY_ENCLOSED_BY = '"' SKIP_HEADER = 1);

-- Create a pipe (simulating Snowpipe)
CREATE OR REPLACE PIPE emp_pipe
  AUTO_INGEST = FALSE
AS
COPY INTO emp_raw
FROM @emp_stage
FILE_FORMAT = (TYPE = 'CSV' FIELD_OPTIONALLY_ENCLOSED_BY = '"' SKIP_HEADER = 1)
ON_ERROR = 'CONTINUE';

