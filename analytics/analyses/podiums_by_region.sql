-- Podium finishes by the region of the driver's nationality.
select
    d.nationality_region,
    count_if(f.is_podium) as podiums
from {{ ref('fact_session_results') }} as f
join {{ ref('dim_drivers') }}          as d using (driver_id)
where f.session_type = 'RACE'
group by d.nationality_region
order by podiums desc
