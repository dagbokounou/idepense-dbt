{{ config(alias='fact_depense', materialized='incremental', unique_key='numero_depense') }}
select * from {{ ref('fact_depense') }}
{% if is_incremental() %}
where date_depense >= (select max(date_depense) from {{ this }})
{% endif %}
