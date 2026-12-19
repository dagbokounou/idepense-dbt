select sous_categorie, categorie
from {{ ref('_stg_sous_categorie_deduplicated') }}
where rn = 1
  and sous_categorie is not null
  and categorie is not null
  and categorie_inconnue = 0