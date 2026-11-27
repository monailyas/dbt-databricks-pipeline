-- Silver races (replaces 03-Silver/02.Transform races data)
-- Drops url, renames columns, removes duplicates on (season, round), title-cases circuit_id and race_name.

with renamed as (
    select
        season,
        round,
        raceName   as race_name,
        date,
        circuitId  as circuit_id,
        ingestion_timestamp
    from {{ ref('stg_races') }}
    where season is not null
      and round  is not null
),

deduplicated as (
    select * from renamed
    qualify row_number() over (partition by season, round order by date) = 1
)

select
    season,
    round,
    initcap(race_name)  as race_name,
    date,
    initcap(circuit_id) as circuit_id,
    ingestion_timestamp
from deduplicated
