[![Snowflake - Certified](https://img.shields.io/badge/Snowflake-Certified-2ea44f?style=for-the-badge&logo=snowflake)](https://www.snowflake.com/en/developers/guides/)

# Data Analysis and Churn Prediction Using Snowflake Notebooks

## Overview

This repository contains the setup SQL scripts and **Snowflake Notebook in Workspaces** for building an end-to-end telecom subscriber churn pipeline on Snowflake:

1. **`scripts/setup.sql`** — Creates the `CHURN_DATA_SCIENTIST` role, `CHURN_PROD.ANALYTICS` schema, `CHURN_DS_WH` warehouse, and grants for `SYSTEM_COMPUTE_POOL_CPU` and Snowflake Model Registry.
2. **`notebooks/telco_churn_prediction.ipynb`** — End-to-end Workspace notebook (Container Runtime `3.0`) that auto-detects the Parquet schema from cloud storage with `INFER_SCHEMA`, loads `3,333` subscriber records, standardizes column identifiers and curates `CUSTOMER_CHURN_BASE` in Snowpark, visualizes behavioral churn signals with Altair, engineers churn features (`CUSTOMER_CHURN_FEATURES`), streams them via Container Runtime `DataConnector` into a class-balanced `RandomForestClassifier`, logs the model with Snowpark lineage and built-in SHAP explainability to **Snowflake Model Registry** (`CHURN_PROD.ANALYTICS.TELCO_CHURN_MODEL`), and scores plus explains new subscriber profiles from both Python (`mv.run`) and SQL (`MODEL(...)!PREDICT(...)` / `MODEL(...)!EXPLAIN(...)`).
3. **`scripts/teardown.sql`** — Drops the personal notebook service, database, warehouse, and role created during the quickstart.

## Step-by-Step Guide
For prerequisites, environment setup, and step-by-step instructions, follow the [Snowflake Quickstart Guide](https://www.snowflake.com/en/developers/guides/data-analysis-and-churn-prediction-using-snowflake-notebooks/).
