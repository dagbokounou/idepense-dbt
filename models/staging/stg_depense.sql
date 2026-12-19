select numero_depense, date_depense, description_depense, categorie_depense,
       sous_categorie_depense, tiers, montant_depense
from {{ ref('_stg_depense_deduplicated') }}
where rn = 1
  and rn_fonctionnel = 1
  and numero_depense is not null
  and date_depense is not null
  and montant_depense > 0
  and sous_categorie_inconnue = 0