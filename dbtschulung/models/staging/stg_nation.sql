select
n_nationkey,
n_name
FROM
{{source('raw_data','nation')}}