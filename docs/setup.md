# Setup

1. Create an ADLS Gen2 account and container and a Unity Catalog-enabled Azure Databricks workspace.
2. Create an Azure Databricks access connector with managed identity. Grant it the required storage data access on the container and create the Unity Catalog storage credential `sc_uber`.
3. Replace the storage placeholders in `01_setup.sql` and run it with the necessary Unity Catalog permissions. Keep managed storage separate from the external volume.
4. Upload `data/UberRequestData1.csv` to `landing/operational_data/` in the container.
5. Import the SQL and Python source notebooks into Databricks. Run setup, then either Bronze query notebook; run the Python notebook before the additional analytics queries.

I keep the raw timestamps as strings in Bronze because the file mixes slash-separated and hyphen-separated date formats. Silver would parse each format explicitly, validate request IDs and preserve null drop times for incomplete trips. Gold would aggregate demand and fulfillment by time and pickup point.

The source notebooks use a full replacement for the Python Bronze table, not incremental ingestion. The Silver and Gold schemas are reserved for later transformations. This configuration needs validation in the target workspace.
