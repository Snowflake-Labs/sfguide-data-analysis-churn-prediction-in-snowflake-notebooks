USE ROLE securityadmin;

-- Create role for the quickstart
CREATE OR REPLACE ROLE churn_data_scientist;

USE ROLE accountadmin;

-- Create database and schema
CREATE OR REPLACE DATABASE churn_prod;
CREATE OR REPLACE SCHEMA churn_prod.analytics;

-- Create query warehouse for SQL and Snowpark pushdown
CREATE OR REPLACE WAREHOUSE churn_ds_wh
    WAREHOUSE_SIZE = 'xsmall'
    WAREHOUSE_TYPE = 'standard'
    AUTO_SUSPEND = 60
    AUTO_RESUME = TRUE
    INITIALLY_SUSPENDED = TRUE
    COMMENT = 'Query warehouse for Telco Churn Prediction quickstart';

USE WAREHOUSE churn_ds_wh;

-- Grant warehouse privileges
GRANT USAGE, OPERATE, MONITOR, MODIFY ON WAREHOUSE churn_ds_wh TO ROLE churn_data_scientist;

-- Grant compute pool usage so the role can start a Workspace Notebook service
GRANT USAGE ON COMPUTE POOL SYSTEM_COMPUTE_POOL_CPU TO ROLE churn_data_scientist;

-- Grant database, schema, stage, and Model Registry privileges
GRANT ALL ON DATABASE churn_prod TO ROLE churn_data_scientist;
GRANT ALL ON SCHEMA churn_prod.analytics TO ROLE churn_data_scientist;
GRANT CREATE STAGE ON SCHEMA churn_prod.analytics TO ROLE churn_data_scientist;
GRANT CREATE MODEL ON SCHEMA churn_prod.analytics TO ROLE churn_data_scientist;
GRANT ALL ON ALL STAGES IN SCHEMA churn_prod.analytics TO ROLE churn_data_scientist;
GRANT ALL ON ALL STAGES IN SCHEMA churn_prod.public TO ROLE churn_data_scientist;

-- Grant role to SYSADMIN (role hierarchy best practice) and the current user
GRANT ROLE churn_data_scientist TO ROLE sysadmin;
SET my_user_var = (SELECT '"' || CURRENT_USER() || '"');
GRANT ROLE churn_data_scientist TO USER identifier($my_user_var);

USE ROLE churn_data_scientist;
USE WAREHOUSE churn_ds_wh;
USE DATABASE churn_prod;
USE SCHEMA analytics;

SELECT 'Churn prediction environment setup is complete.' AS status;
