{{ config(alias='dim_description') }}
select * from {{ ref('dim_description') }}
