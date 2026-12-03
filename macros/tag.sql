{% macro tag(col_name, low_max=100, mid_max=300) %}
    CASE
        WHEN {{ col_name }} IS NULL THEN 'unknown'
        WHEN {{ col_name }} < {{ low_max }} THEN 'low'
        WHEN {{ col_name }} < {{ mid_max }} THEN 'medium'
        ELSE 'high'
    END
{% endmacro %}