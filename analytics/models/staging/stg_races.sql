-- Staging model for races (replaces 02-Bronze/02.Ingest race file)
-- Source: f1_raw.landing.races (from races.csv)

select
    cast(season     as int)    as season,
    cast(round      as int)    as round,
    cast(url        as string) as url,
    cast(raceName   as string) as raceName,
    cast(date       as date)   as date,
    cast(circuitId  as string) as circuitId,
    current_timestamp()        as ingestion_timestamp
from {{ source('landing', 'races') }}
