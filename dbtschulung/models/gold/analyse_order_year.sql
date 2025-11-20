select
  year(order_date)   AS order_year
  from {{ ref('f_sales_lineitem') }} 
  group by 1
  
  