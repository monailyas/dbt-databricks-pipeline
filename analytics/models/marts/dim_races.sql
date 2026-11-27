-- Dimension: one row per race, with circuit details.
-- Replaces 04-Gold/01. Build races dimensions.
-- race_key is the key that the fact table uses to join here.

select
    {{ race_key('r.season', 'r.round') }} as race_key,
    r.season,
    r.round,
    r.race_name,
    r.date          as race_date,
    c.circuit_name,
    c.locality,
    c.country
from {{ ref('int_races') }}     as r
inner join {{ ref('int_circuits') }} as c
    on r.circuit_id = c.circuit_id
