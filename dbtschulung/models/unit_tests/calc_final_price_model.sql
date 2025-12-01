-- models/unit_tests/calc_final_price_model.sql
select
  {{ calculate_final_price('l_extendedprice','l_discount') }} as final_price
from {{ ref('stg_lineitem') }}