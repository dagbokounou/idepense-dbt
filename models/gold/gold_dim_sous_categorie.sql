{{ config(alias='dim_sous_categorie') }}
select * from {{ ref('dim_sous_categorie') }}
