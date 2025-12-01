create or replace database dbt_schulung_db;
create schema dbt_schulung;
drop warehouse dbt_schulung_wh;
create or replace warehouse dbt_schulung_wh  with warehouse_size = xsmall
auto_suspend = 30
auto_resume = true
;

create or replace role dbt_schulung_role;
grant usage on warehouse dbt_schulung_wh to dbt_schulung_role;
grant usage on database dbt_schulung_db to dbt_schulung_role;

-- allow dbt to use the schema
grant usage, create schema on database dbt_schulung_db to role dbt_schulung_role;

--erst schema
--später rechte
create schema dbt_schulung_db.staging;
grant usage, create table, create view, create stage, create file format
    on schema dbt_schulung_db.staging to role dbt_schulung_role;
    grant usage, create table, create view, create stage, create file format
    on schema dbt_schulung_db.dbt_schulung to role dbt_schulung_role;

--snowflake_sample_data.tpch_sf100.customer;
grant select on all tables in schema snowflake_sample_data.tpch_sf100 to role dbt_schulung_role;
grant select on future tables in schema snowflake_sample_data.tpch_sf100 to role dbt_schulung_role;

create or replace user dbt_schulung_user;

grant role dbt_schulung_role to user dbt_schulung_user;
grant role dbt_schulung_role to user lukasweinmann;

select current_user();




Use Role ACCOUNTADMIN;
-- create network rule for external access integration
create or replace network rule dbt_network_rule_lukas
  mode = egress
  type = host_port
  -- minimal url allowlist that is required for dbt deps
  value_list = (
    'hub.getdbt.com',
    'codeload.github.com'
    );


-- create external access integration for dbt access to external dbt package locations
create or replace external access integration dbt_ext_access_lukas
  allowed_network_rules = (dbt_network_rule_lukas)
  enabled = true;




-- create schema for external integrations
create or replace schema dbt_schulung_db.integrations;

  --

DROP SECRET tb_dbt_git_secret;
create or replace secret dbt_schulung_db.integrations.tb_dbt_git_secret_lukas
  type = password
  username = 'lukas.weinmann@axa.de'
  password = 'blabla';

use  dbt_schulung_db.integrations;
DROP API INTEGRATION tb_dbt_git_api_integration;
create or replace api integration tb_dbt_git_api_integration_lukas
  api_provider = git_https_api
  api_allowed_prefixes = ('https://github.com/luk-axa')
  -- Comment out the following line if your forked repository is public
  allowed_authentication_secrets = (dbt_schulung_db.integrations.tb_dbt_git_secret_lukas)
  enabled = true;

show integrations;

grant usage on integration tb_dbt_git_api_integration_lukas to role dbt_schulung_role;
grant usage on secret tb_dbt_git_secret_lukas to role dbt_schulung_role;
grant usage on network rule dbt_network_rule_lukas to role dbt_schulung_role;
grant usage on integration dbt_ext_access_lukas to role dbt_schulung_role;

SHOW GIT REPOSITORIES;

DESCRIBE GIT REPOSITORY;


SELECT * FROM DBT_SCHULUNG_DB.STAGING;



DROP DATABASE DBT_SCHULUNG_GOLD;