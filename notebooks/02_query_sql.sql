-- Databricks notebook source
CREATE OR REPLACE VIEW catalog_uber.bronze.v_uber AS
SELECT `Request id` AS request_id, `Pickup point` AS pickup_point,
       `Driver id` AS driver_id, Status AS status,
       `Request timestamp` AS request_timestamp, `Drop timestamp` AS drop_timestamp
FROM read_files('/Volumes/catalog_uber/landing/operational_data/UberRequestData1.csv',
                format => 'csv', header => true, inferSchema => false);
-- COMMAND ----------
SELECT * FROM catalog_uber.bronze.v_uber;
