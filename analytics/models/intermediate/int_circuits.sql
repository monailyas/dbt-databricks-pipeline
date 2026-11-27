-- Silver circuits (replaces 03-Silver/01.Transform circuits data)
-- Drops url, renames columns, removes null ids and duplicates, title-cases circuit_id and locality.

with renamed as (
    select
        circuitId     as circuit_id,
        circuitName   as circuit_name,
        lat           as latitude,
        long          as longitude,
        locality,
        country,
        ingestion_timestamp
    from {{ ref('stg_circuits') }}
),

valid as (
    select * from renamed
    where circuit_id is not null
),

deduplicated as (
    select * from valid
    qualify row_number() over (partition by circuit_id order by circuit_name) = 1
)

select
    initcap(circuit_id) as circuit_id,
    circuit_name,
    latitude,
    longitude,
    initcap(locality)   as locality,
    country,
    ingestion_timestamp
from deduplicated
