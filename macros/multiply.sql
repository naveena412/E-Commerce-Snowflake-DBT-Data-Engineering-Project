{% macro multiply(col_a, col_b, precision=2) %}
    ROUND(COALESCE({{ col_a }}, 0) * COALESCE({{ col_b }}, 0), {{ precision }})
{% endmacro %}