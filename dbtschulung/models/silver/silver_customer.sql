select
  cast(c_custkey   as bigint) as customer_id,
  c_name                      as customer_name,
  cast(c_nationkey as int)    as nation_id,       -- bleibt hier nur als schlüssel, keine nation-join
  c_mktsegment                as mktsegment,
  c_phone                     as customer_phone,
  cast(c_acctbal as number(18,2)) as customer_acctbal
from {{ ref('stg_customer') }}