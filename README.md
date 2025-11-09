# snowflake-ingest-demo

Simple demo showing:
- create table, stage, pipe (sql/create_table_stage_pipe.sql)
- upload CSV to internal stage (data/sample_emps.csv)
- load via ALTER PIPE ... REFRESH

Run:
1. snowsql -c <your-conn> -f sql/create_table_stage_pipe.sql
2. snowsql -c <your-conn> -q "PUT file://./data/sample_emps.csv @emp_stage AUTO_COMPRESS=FALSE;"
3. snowsql -c <your-conn> -q "ALTER PIPE emp_pipe REFRESH;"
