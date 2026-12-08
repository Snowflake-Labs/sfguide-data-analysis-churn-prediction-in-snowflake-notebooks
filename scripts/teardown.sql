USE ROLE accountadmin;

-- Drop the personal Workspace Notebook service if created during the quickstart
SET churn_service_fqn = (SELECT '"USER$' || CURRENT_USER() || '".PUBLIC.CHURN_SERVICE');
DROP SERVICE IF EXISTS identifier($churn_service_fqn);

-- Drop database and warehouse
DROP DATABASE IF EXISTS churn_prod;
DROP WAREHOUSE IF EXISTS churn_ds_wh;

USE ROLE securityadmin;
DROP ROLE IF EXISTS churn_data_scientist;
