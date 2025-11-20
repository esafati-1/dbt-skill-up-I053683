{% macro calculate_final_price(extended_price_column, discount_column) %}
    (cast({{ extended_price_column }} as number(18,2)) * (1 - cast({{ discount_column }} as number(9,4)))) as final_price
{% endmacro %}