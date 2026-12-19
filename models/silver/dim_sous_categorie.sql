select
    row_number() over (order by sous_categorie) as id_dim_sous_categorie,
    sous_categorie,
    categorie
from {{ ref('stg_sous_categorie') }}