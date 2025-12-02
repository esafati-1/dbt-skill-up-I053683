{% set country = var('country_default', 'GERMANY') %}

select
  extract(year    from f.order_date)   as order_year,
  extract(quarter from f.order_date)   as order_quarter,

  d.mktsegment,
  sum(f.extended_price)                as total_extended_price, 
  sum(f.final_price)                   as total_sales,
  count(*)                             as line_count,
    '{{ country }}'  as target_country
from {{ ref('f_sales_lineitem') }} f
join {{ ref('dim_customer') }} d
  on f.customer_sk = d.customer_sk
  where d.nation_name =  '{{ country }}' 
group by 1, 2, 3
