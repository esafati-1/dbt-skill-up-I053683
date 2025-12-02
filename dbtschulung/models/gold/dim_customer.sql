select
  cust.customer_sk,
  cust.customer_name,
  cust.mktsegment,
  cust.customer_phone,
  cust.customer_acctbal,
  nat.nation_name   -- optional für spätere Erweiterungen (NATION-Dim)
from {{ ref('silver_customer') }} cust
    left join {{ref('silver_nation')}} nat on cust.nation_sk = nat.nation_sk


