# Databricks notebook source
from pyspark.sql import functions as F

dbutils.widgets.text('source_path', '/Volumes/catalog_uber/landing/operational_data/UberRequestData1.csv')
df = spark.read.option('header', True).csv(dbutils.widgets.get('source_path'))
df_rename_columns = df.select(
    F.col('Request id').alias('request_id'),
    F.col('Pickup point').alias('pickup_point'),
    F.col('Driver id').alias('driver_id'),
    F.col('Status').alias('status'),
    F.col('Request timestamp').alias('request_timestamp'),
    F.col('Drop timestamp').alias('drop_timestamp'),
)
display(df_rename_columns)
df_rename_columns.writeTo('catalog_uber.bronze.py_uber').using('delta').createOrReplace()
