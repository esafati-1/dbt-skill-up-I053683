
select
  li.order_id,
  li.line_number,
  o.order_date,
  o.order_status,
  o.total_price,             -- Kopfinformation optional
  dc.customer_id as customer_sk,
  /* Kennzahlen */
  li.extended_price,
  li.discount,
  li.tax,
  li.final_price
from {{ ref('silver_lineitem') }} li
join {{ ref('silver_orders') }}   o  on o.order_id = li.order_id
join {{ ref('silver_customer') }}        dc on dc.customer_id = o.customer_id
