-- Staging model for constructors (replaces 02-Bronze/03.Ingest constructor file)
-- Source: f1_raw.landing.constructors (from constructors.json)

select
    cast(constructorId as string) as constructorId,
    cast(name          as string) as name,
    cast(nationality   as string) as nationality,
    cast(url           as string) as url,
    current_timestamp()           as ingestion_timestamp
from {{ source('landing', 'constructors') }}
