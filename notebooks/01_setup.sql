-- Databricks notebook source
-- Replace the storage account and container placeholders before running.
-- Create storage credential sc_uber using an Azure managed identity first.
CREATE EXTERNAL LOCATION IF NOT EXISTS ext_uber
URL 'abfss://<container>@<storage-account>.dfs.core.windows.net/'
WITH (STORAGE CREDENTIAL sc_uber);
-- COMMAND ----------
CREATE CATALOG IF NOT EXISTS catalog_uber
MANAGED LOCATION 'abfss://<container>@<storage-account>.dfs.core.windows.net/managed/';
-- COMMAND ----------
CREATE SCHEMA IF NOT EXISTS catalog_uber.landing;
CREATE SCHEMA IF NOT EXISTS catalog_uber.bronze;
CREATE SCHEMA IF NOT EXISTS catalog_uber.silver;
CREATE SCHEMA IF NOT EXISTS catalog_uber.gold;
-- COMMAND ----------
CREATE EXTERNAL VOLUME IF NOT EXISTS catalog_uber.landing.operational_data
LOCATION 'abfss://<container>@<storage-account>.dfs.core.windows.net/landing/operational_data/';
