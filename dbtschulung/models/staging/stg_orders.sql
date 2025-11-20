select
o_orderkey,
o_custkey,
o_totalprice,
o_orderdate,
o_orderstatus,
o_shippriority
from {{ source('raw_data', 'orders') }}