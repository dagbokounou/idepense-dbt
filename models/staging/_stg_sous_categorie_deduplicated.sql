with cleaned_sous_categorie as (
select nullif(trim(sous_categorie), '') as sous_categorie,
       nullif(trim(categorie), '') as categorie
from {{ source('ods', 'SOUS_CATEGORIE_DEPENSE') }})
select c.*,
       case when k.categorie is null then 1 else 0 end as categorie_inconnue,
       row_number() over (partition by c.sous_categorie order by c.categorie) as rn
from cleaned_sous_categorie c
left join {{ ref('stg_categorie') }} k on c.categorie = k.categorie