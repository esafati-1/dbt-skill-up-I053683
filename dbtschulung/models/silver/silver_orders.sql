select
  cast(o_orderkey as bigint)         as order_id,
  cast(o_custkey  as bigint)         as customer_id,
  cast(o_totalprice as decimal(18,2)) as total_price,
  cast(o_orderdate as date)          as order_date,
  o_orderstatus                      as order_status,
  o_shippriority                     as ship_priority
from {{ ref('stg_orders') }} 
where o_orderstatus != 'P'