with cleaned_categorie as (
select nullif(trim(categorie), '') as categorie
from {{ source('ods', 'CATEGORIE_DEPENSE') }})
select c.*,
       row_number() over (partition by c.categorie order by c.categorie) as rn
from cleaned_categorie c

