-- Staging model for results (replaces 02-Bronze/05.Ingest results folder)
-- Source: f1_raw.landing.results (from the yearly files in results/)

select
    cast(date          as date)   as date,
    cast(raceName      as string) as raceName,
    cast(round         as int)    as round,
    cast(season        as int)    as season,
    cast(url           as string) as url,
    cast(constructorId as string) as constructorId,
    cast(driverId      as string) as driverId,
    cast(grid          as int)    as grid,
    cast(laps          as int)    as laps,
    cast(number        as int)    as number,
    cast(points        as float)  as points,
    cast(position      as int)    as position,
    cast(positionText  as string) as positionText,
    cast(status        as string) as status,
    current_timestamp()           as ingestion_timestamp
from {{ source('landing', 'results') }}
