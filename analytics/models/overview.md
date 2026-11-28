{% docs __overview__ %}

# Formula 1 data pipeline

This project turns raw Formula 1 files into a star schema.

| Layer | Folder | Prefix | Purpose |
|-------|--------|--------|---------|
| Staging | `models/staging` | `stg_` | Cast the raw columns to the right types |
| Intermediate | `models/intermediate` | `int_` | Rename, filter and remove duplicates |
| Marts | `models/marts` | `dim_`, `fact_` | Star schema for analysis |

Start with `fact_session_results`. It joins to `dim_races`, `dim_drivers` and `dim_constructors`.

{% enddocs %}
