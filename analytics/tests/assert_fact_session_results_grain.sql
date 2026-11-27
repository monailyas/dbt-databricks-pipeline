-- Fails if the fact table has more than one row for the same
-- session_type, season, round, constructor_id and driver_id.

select
    session_type,
    season,
    round,
    constructor_id,
    driver_id,
    count(*) as row_count
from {{ ref('fact_session_results') }}
group by 1, 2, 3, 4, 5
having count(*) > 1
