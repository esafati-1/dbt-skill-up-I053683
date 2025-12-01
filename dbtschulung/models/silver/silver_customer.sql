select
{{ dbt_utils.generate_surrogate_key(['c_custkey'])}} as customer_sk,
  c_name                      as customer_name,
{{ dbt_utils.generate_surrogate_key(['c_nationkey'])}} as nation_sk,       -- bleibt hier nur als schlüssel, keine nation-join
  c_mktsegment                as mktsegment,
  c_phone                     as customer_phone,
  cast(c_acctbal as number(18,2)) as customer_acctbal
from {{ ref('stg_customer') }}