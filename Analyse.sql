select * from DBT_SCHULUNG_DB.DBT_SCHULUNG.STG_NATION where n_name like 'G%';

select * from SNOWFLAKE_SAMPLE_DATA.TPCH_SF100.LINEITEM limit 5
;

SELECT distinct year(o_orderdate) as jahr, month(o_orderdate) as monat from SNOWFLAKE_SAMPLE_DATA.TPCH_SF100.ORDERS order by jahr asc, monat asc;

select * from SNOWFLAKE_SAMPLE_DATA.TPCH_SF100.ORDERS where YEAR(o_orderdate) = 1992 limit 10; 

SELECT DISTINCT YEAR(o_orderdate) from DBT_SCHULUNG_DB.DBT_SCHULUNG.STG_ORDERS_FAKER;
SELECT DISTINCT YEAR(o_orderdate) from DBT_SCHULUNG_DB.DBT_SCHULUNG.STG_ORDERS;
