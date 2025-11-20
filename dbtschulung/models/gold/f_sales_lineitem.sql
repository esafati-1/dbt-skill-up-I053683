
SELECT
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
FROM {{ ref('silver_lineitem') }} li
JOIN {{ ref('silver_orders') }}   o  ON o.order_id = li.order_id
JOIN {{ ref('silver_customer') }}        dc ON dc.customer_id = o.customer_id
