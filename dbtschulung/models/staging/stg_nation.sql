select
n_nationkey,
n_name
from
{{source('raw_data','nation')}}