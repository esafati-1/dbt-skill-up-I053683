SELECT
  EXTRACT(YEAR    FROM f.order_date)   AS order_year,
  EXTRACT(QUARTER FROM f.order_date)   AS order_quarter,
  d.mktsegment,
  SUM(f.extended_price)                as total_extended_price, 
  SUM(f.final_price)                   AS total_sales,
  COUNT(*)                             AS line_count
FROM {{ ref('f_sales_lineitem') }} f
JOIN {{ ref('dim_customer') }} d
  ON f.customer_sk = d.customer_sk
GROUP BY 1, 2, 3
