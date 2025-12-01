select
{{ dbt_utils.generate_surrogate_key(['o_orderkey'])}} as order_sk,
{{ dbt_utils.generate_surrogate_key(['o_custkey'])}}   as customer_sk,
  cast(o_totalprice as decimal(18,2)) as total_price,
  cast(o_orderdate as date)          as order_date,
  o_orderstatus                      as order_status,
  o_shippriority                     as ship_priority
from {{ ref('stg_orders') }} 
where o_orderstatus != 'P'