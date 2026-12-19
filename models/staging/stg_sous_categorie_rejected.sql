select sous_categorie, categorie,
       convert_timezone('Europe/Paris', current_timestamp()) as rejected_at,
       case
            when sous_categorie is null   then 'missing sous categorie'
            when categorie is null        then 'missing categorie'
            when categorie_inconnue = 1   then 'unknown categorie'
            when rn > 1                   then 'deduplicate key'
       end as rejected_reason
from {{ ref('_stg_sous_categorie_deduplicated') }}
where rn > 1
   or sous_categorie is null
   or categorie is null
   or categorie_inconnue = 1