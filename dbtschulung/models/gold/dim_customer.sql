select
  customer_id AS customer_sk,
  customer_id AS customer_nk,
  customer_name,
  mktsegment,
  customer_phone,
  customer_acctbal,
  nation_id   -- optional für spätere Erweiterungen (NATION-Dim)
from {{ ref('silver_customer') }}

