-- Silver drivers (replaces 03-Silver/04.Transform drivers data)
-- Drops url, joins givenName + familyName into driver_name (title case),
-- renames columns, removes duplicates, title-cases nationality.

with renamed as (
    select
        driverId    as driver_id,
        initcap(concat_ws(' ', name.givenName, name.familyName)) as driver_name,
        dateOfBirth as date_of_birth,
        nationality,
        ingestion_timestamp
    from {{ ref('stg_drivers') }}
),

deduplicated as (
    select * from renamed
    qualify row_number() over (partition by driver_id order by driver_name) = 1
)

select
    driver_id,
    driver_name,
    date_of_birth,
    initcap(nationality) as nationality,
    ingestion_timestamp
from deduplicated
