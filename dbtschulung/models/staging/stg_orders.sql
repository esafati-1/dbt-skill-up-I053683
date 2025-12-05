{{ config(
    materialized='incremental',
    incremental_strategy='merge',
    unique_key='o_orderkey',
    on_schema_change='ignore'
) }}
select
o_orderkey,
o_custkey,
o_totalprice,
o_orderdate,
o_orderstatus,
o_shippriority
from {{ source('raw_data', 'orders') }} 
where YEAR(o_orderdate) = 1992
{% if is_incremental() %}
or YEAR(o_orderdate) in (SELECT YEAR(o_orderdate) from {{this}} )
or YEAR(o_orderdate) = (SELECT MAX(YEAR(o_orderdate)) + 1 from {{this}} )
{% endif %}