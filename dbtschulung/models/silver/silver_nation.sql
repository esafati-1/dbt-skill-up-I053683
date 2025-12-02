select
{{ dbt_utils.generate_surrogate_key(['n_nationkey'])}} as nation_sk,
n_name as nation_name
from
{{ref('stg_nation')}}