
select
  extract(year    from f.order_date)   as order_year,
  extract(quarter from f.order_date)   as order_quarter,

  d.mktsegment,
  sum(f.extended_price)                as total_extended_price, 
  sum(f.final_price)                   as total_sales,
  count(*)                             as line_count,
{%if target.name == 'andereumgebung' %}
    'Daten aus anderer Umgebung'
{%else%}
    'Daten aus dev'
{%endif%} as datenherkunft
from {{ ref('f_sales_lineitem') }} f
join {{ ref('dim_customer') }} d
  on f.customer_sk = d.customer_sk
group by 1, 2, 3
