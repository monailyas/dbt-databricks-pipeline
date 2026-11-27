-- Silver constructors (replaces 03-Silver/03.Transform constructors data)
-- Drops url, renames columns, removes duplicates, title-cases nationality.

with renamed as (
    select
        constructorId as constructor_id,
        name          as constructor_name,
        nationality,
        ingestion_timestamp
    from {{ ref('stg_constructors') }}
),

deduplicated as (
    select * from renamed
    qualify row_number() over (partition by constructor_id order by constructor_name) = 1
)

select
    constructor_id,
    constructor_name,
    initcap(nationality) as nationality,
    ingestion_timestamp
from deduplicated
