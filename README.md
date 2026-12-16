# Uber Ride Request Analytics

![Azure](https://img.shields.io/badge/Azure-0078D4?style=flat-square) ![Databricks](https://img.shields.io/badge/Databricks-FF3621?style=flat-square&logo=databricks&logoColor=white) ![PySpark](https://img.shields.io/badge/PySpark-E25A1C?style=flat-square&logo=apachespark&logoColor=white) ![Delta Lake](https://img.shields.io/badge/Delta_Lake-00ADD8?style=flat-square)

I wanted to explore how Databricks accesses files in ADLS through Unity Catalog and how the same dataset can be queried using SQL and PySpark. I used ride requests to look at completed trips, cancellations and requests where no cars were available.

## Architecture

```mermaid
flowchart TD
    A[ADLS CSV] --> B[Unity Catalog external volume]
    B --> C[Bronze SQL view]
    B --> D[PySpark Bronze Delta table]
    D --> E[Exploratory SQL queries]
    D -.-> F[Planned Silver transformations]
    F -.-> G[Planned Gold aggregates]
```

I use an external volume to access the source files without embedding storage keys in the notebooks. The SQL view reads the CSV directly, while the PySpark notebook renames the columns and writes a Delta table. The Silver and Gold schemas are created for future work; the transformations for those layers are not implemented here.

## Data

The included CSV has 6,745 requests and six columns: request ID, pickup point, driver ID, status, request timestamp and drop timestamp.

| Status | Requests |
| --- | ---: |
| Trip Completed | 2,831 |
| No Cars Available | 2,650 |
| Cancelled | 1,264 |

There are 3,507 city requests and 3,238 airport requests. Missing driver IDs and drop timestamps are meaningful for unfulfilled requests, so I do not drop those rows. Request IDs are unique in this file.

## Notebooks

| Notebook | Purpose |
| --- | --- |
| `01_setup.sql` | External location, catalog, schemas and volume |
| `02_query_sql.sql` | Read CSV with headers and create a Bronze view |
| `03_query_python.py` | Rename columns and create a Bronze Delta table |
| `04_request_analysis.sql` | Additional exploratory queries for request status and completion rates |

See [setup instructions](docs/setup.md) to run the notebooks. The portable configuration has not been tested in a new Azure workspace.

## What I would improve next

- Parse mixed timestamp formats and validate the resulting dates in Silver.
- Add incremental ingestion and request-ID-based MERGE for recurring files.
- Build Gold aggregates for hourly demand and fulfillment rates.
- Add data quality checks and schedule the pipeline as a Databricks job.

## Dataset note

The dataset is included for analysis. Its original redistribution terms have not been verified.
