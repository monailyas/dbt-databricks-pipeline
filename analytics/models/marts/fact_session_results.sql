-- Fact: one row per driver, constructor and session (race or sprint).
-- Replaces 04-Gold/04. Build results fact.
-- Grain: session_type + season + round + constructor_id + driver_id.

with race_results as (
    select 'RACE' as session_type, * from {{ ref('int_results') }}
),

sprint_results as (
    select 'SPRINT' as session_type, * from {{ ref('int_sprints') }}
),

all_sessions as (
    select * from race_results
    union all
    select * from sprint_results
)

select
    session_type,
    {{ race_key('season', 'round') }}  as race_key,
    season,
    round,
    driver_id,
    constructor_id,
    grid_positions,
    completed_laps,
    car_number,
    points,
    position_finished,
    finsih_position_text,
    status,
    coalesce(position_finished = 1, false)             as is_win,
    coalesce(position_finished between 1 and 3, false) as is_podium,
    coalesce(points > 0, false)                        as has_points
from all_sessions
