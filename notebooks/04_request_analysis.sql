-- Databricks notebook source
-- Additional exploratory queries; run after the Bronze notebook.
SELECT pickup_point, status, COUNT(*) AS requests
FROM catalog_uber.bronze.py_uber GROUP BY pickup_point, status;
-- COMMAND ----------
SELECT pickup_point, COUNT(*) AS requests,
       SUM(CASE WHEN status = 'Trip Completed' THEN 1 ELSE 0 END) AS completed,
       ROUND(100.0 * SUM(CASE WHEN status = 'Trip Completed' THEN 1 ELSE 0 END) / COUNT(*), 2) AS completion_pct
FROM catalog_uber.bronze.py_uber GROUP BY pickup_point;
