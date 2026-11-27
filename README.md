# Formula 1 Data Pipeline: Databricks + dbt

A data pipeline for Formula 1 data. It reads raw files on Azure, transforms them with **dbt** on **Databricks**, and builds a **star schema** that is ready for analysis.

## Architecture

```
Azure Data Lake (f1-raw container)
   │  CSV and JSON files
   ▼
f1_raw.landing          Raw tables (Unity Catalog, read-only)
   │  source()
   ▼
f1_dev.staging          Clean data types, one model per raw table        (stg_*)
   │  ref()
   ▼
f1_dev.silver           Business rules: renamed columns, no nulls,        (int_*)
   │  ref()             no duplicates, title-case text
   ▼
f1_dev.gold             Star schema for analysis                          (dim_*, fact_*)
```

Three Unity Catalog catalogs separate the environments:

| Catalog   | Purpose                      | Written by          |
|-----------|------------------------------|---------------------|
| `f1_raw`  | Raw data                     | Ingestion only      |
| `f1_dev`  | Development models           | Developers          |
| `f1_prod` | Production models            | Service principal   |

Each catalog has its own Azure container, access connector, storage credential and external location.

## Star schema

```mermaid
erDiagram
    fact_session_results }o--|| dim_races        : race_key
    fact_session_results }o--|| dim_drivers      : driver_id
    fact_session_results }o--|| dim_constructors : constructor_id

    fact_session_results {
        string session_type "RACE or SPRINT"
        string race_key
        string driver_id
        string constructor_id
        int    grid_positions
        int    completed_laps
        float  points
        int    position_finished
        bool   is_win
        bool   is_podium
        bool   has_points
    }
    dim_races {
        string race_key PK
        int    season
        int    round
        string race_name
        date   race_date
        string circuit_name
        string locality
        string country
    }
    dim_drivers {
        string driver_id PK
        string driver_name
        date   date_of_birth
        string nationality
        string nationality_region
    }
    dim_constructors {
        string constructor_id PK
        string constructor_name
        string nationality
        string nationality_region
    }
```

The fact table has one row per driver and constructor for each race or sprint session.

## Project layout

```
analytics/
  models/
    staging/        stg_*   cast types, one model per raw table
    intermediate/   int_*   clean and standardize (silver)
    marts/          dim_*, fact_*   star schema (gold)
  seeds/            ref_nationality_region.csv
  macros/           generate_schema_name, race_key
  tests/            custom data tests
  analyses/         example queries on the star schema
```

## How to run

1. Install the dependencies: `uv sync`
2. Copy `analytics/profiles.yml.example` to `~/.dbt/profiles.yml` and add your Databricks host, warehouse path and token. Never commit this file.
3. Build everything:

```bash
cd analytics
dbt seed
dbt build
```

To build one layer: `dbt build --select staging`, `--select intermediate` or `--select marts`.

To read the documentation: `dbt docs generate` and then `dbt docs serve`.

## Data quality

- Source tables are declared in `models/staging/sources.yml`.
- Keys are tested with `unique` and `not_null`.
- The fact table is tested with `relationships` to every dimension.
- A custom test checks that the fact table has one row per grain.

## Tools

Databricks (Unity Catalog, SQL warehouse), dbt, Azure Data Lake Storage, Python and uv.
