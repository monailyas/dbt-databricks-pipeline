-- Dimension: one row per driver, with the region of the driver's nationality.
-- Replaces 04-Gold/03. Build drivers dimensions.

select
    d.driver_id,
    d.driver_name,
    d.date_of_birth,
    d.nationality,
    coalesce(n.region, 'Unknown') as nationality_region
from {{ ref('int_drivers') }} as d
left join {{ ref('ref_nationality_region') }} as n
    on d.nationality = n.nationality
