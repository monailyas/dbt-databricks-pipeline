-- Drivers with the most race wins of all time.
select
    d.driver_name,
    d.nationality,
    count_if(f.is_win) as wins
from {{ ref('fact_session_results') }} as f
join {{ ref('dim_drivers') }}          as d using (driver_id)
where f.session_type = 'RACE'
group by d.driver_name, d.nationality
order by wins desc
limit 10
