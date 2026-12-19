select categorie
from {{ ref('_stg_categorie_deduplicated') }}
where rn = 1
  and categorie is not null