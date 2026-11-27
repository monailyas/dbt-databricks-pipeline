{# Builds the key that joins the fact table to dim_races, for example "2024-05". #}
{% macro race_key(season, round) -%}
    concat(cast({{ season }} as string), '-', lpad(cast({{ round }} as string), 2, '0'))
{%- endmacro %}
