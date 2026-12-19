select numero_depense, date_depense, description_depense, categorie_depense,
       sous_categorie_depense, tiers, montant_depense,
       convert_timezone('Europe/Paris', current_timestamp()) as rejected_at,
       case
            when numero_depense is null         then 'missing depense identifier'
            when date_depense is null           then 'invalid date'
            when montant_depense is null        then 'missing amount'
            when montant_depense <= 0           then 'non positive amount'
            when sous_categorie_inconnue = 1    then 'unknown sous categorie'
            when rn > 1                         then 'deduplicate key'
            when rn_fonctionnel > 1             then 'functional duplicate'
       end as rejected_reason
from {{ ref('_stg_depense_deduplicated') }}
where rn > 1
   or rn_fonctionnel > 1
   or numero_depense is null
   or date_depense is null
   or montant_depense is null
   or montant_depense <= 0
   or sous_categorie_inconnue = 1