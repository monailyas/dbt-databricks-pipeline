-- Dimension: one row per constructor (team), with the region of its nationality.
-- Replaces 04-Gold/02. Build constructors dimensions.

select
    c.constructor_id,
    c.constructor_name,
    c.nationality,
    coalesce(n.region, 'Unknown') as nationality_region
from {{ ref('int_constructors') }} as c
left join {{ ref('ref_nationality_region') }} as n
    on c.nationality = n.nationality
