select
{{ dbt_utils.generate_surrogate_key(['l_orderkey'])}} as order_sk,
{{ dbt_utils.generate_surrogate_key(['l_linenumber'])}} as line_number,
  cast(l_extendedprice as number(18,2))  as extended_price,
  cast(l_discount     as number(9,4))    as discount,
  cast(l_tax          as number(9,4))    as tax,
  cast(l_shipdate     as date)           as ship_date,
  cast(l_commitdate   as date)           as commit_date,
  cast(l_receiptdate  as date)           as receipt_date,
  l_returnflag                              as return_flag,
  l_linestatus                               as line_status,
  /* umsatz nach rabatt (ohne steuer) */
  {{ calculate_final_price('l_extendedprice','l_discount') }} as final_price
from {{ ref('stg_lineitem') }}
where l_orderkey is not null
  and l_extendedprice is not null
  and l_discount between 0 and 1
