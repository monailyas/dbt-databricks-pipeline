-- Staging model for drivers (replaces 02-Bronze/04.Ingest drivers file)
-- Source: f1_raw.landing.drivers (from drivers.json)
-- The nested "name" column is kept as a struct, as in the bronze notebook.

select
    cast(driverId    as string) as driverId,
    struct(
        cast(name.givenName  as string) as givenName,
        cast(name.familyName as string) as familyName
    )                           as name,
    cast(dateOfBirth as date)   as dateOfBirth,
    cast(nationality as string) as nationality,
    cast(url         as string) as url,
    current_timestamp()         as ingestion_timestamp
from {{ source('landing', 'drivers') }}
