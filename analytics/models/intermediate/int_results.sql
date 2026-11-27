-- Silver results (replaces 03-Silver/05.Transform results data)
-- Drops url, renames columns, removes rows with missing keys, removes duplicates,
-- title-cases race_name.
-- Column names match the silver notebook (including "finsih_position_text").

with renamed as (
    select
        date          as results_date,
        raceName      as race_name,
        round,
        season,
        constructorId as constructor_id,
        driverId      as driver_id,
        grid          as grid_positions,
        laps          as completed_laps,
        number        as car_number,
        points,
        position      as position_finished,
        positionText  as finsih_position_text,
        status,
        ingestion_timestamp
    from {{ ref('stg_results') }}
),

valid as (
    select * from renamed
    where season         is not null
      and round          is not null
      and constructor_id is not null
      and driver_id      is not null
),

deduplicated as (
    select * from valid
    qualify row_number() over (
        partition by season, round, constructor_id, driver_id
        order by position_finished nulls last
    ) = 1
)

select
    results_date,
    initcap(race_name) as race_name,
    round,
    season,
    constructor_id,
    driver_id,
    grid_positions,
    completed_laps,
    car_number,
    points,
    position_finished,
    finsih_position_text,
    status,
    ingestion_timestamp
from deduplicated
