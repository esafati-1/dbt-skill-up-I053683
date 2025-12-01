select
  customer_sk,
  customer_name,
  mktsegment,
  customer_phone,
  customer_acctbal,
  nation_sk   -- optional für spätere Erweiterungen (NATION-Dim)
from {{ ref('silver_customer') }}

