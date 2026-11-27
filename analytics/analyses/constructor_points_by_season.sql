-- Total points for each constructor in each season (races and sprints).
select
    f.season,
    c.constructor_name,
    sum(f.points) as total_points
from {{ ref('fact_session_results') }}    as f
join {{ ref('dim_constructors') }}        as c using (constructor_id)
group by f.season, c.constructor_name
order by f.season desc, total_points desc
