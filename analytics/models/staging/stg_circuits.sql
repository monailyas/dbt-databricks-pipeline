-- Staging model for circuits (replaces 02-Bronze/01.Ingest circuit file)
-- Source: f1_raw.landing.circuits (from circuits.csv)

select
    cast(circuitId   as string) as circuitId,
    cast(url         as string) as url,
    cast(circuitName as string) as circuitName,
    cast(lat         as double) as lat,
    cast(long        as double) as long,
    cast(locality    as string) as locality,
    cast(country     as string) as country,
    current_timestamp()         as ingestion_timestamp
from {{ source('landing', 'circuits') }}
where circuitId is not null
qualify row_number() over (partition by circuitId order by circuitName) = 1