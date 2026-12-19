select categorie,
       convert_timezone('Europe/Paris', current_timestamp()) as rejected_at,
       case
            when categorie is null then 'missing categorie'
            when rn > 1            then 'deduplicate key'
       end as rejected_reason
from {{ ref('_stg_categorie_deduplicated') }}
where rn > 1
   or categorie is null