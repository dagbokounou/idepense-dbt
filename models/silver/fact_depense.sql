select d.numero_depense,
       d.date_depense,
       sc.id_dim_sous_categorie,
       de.id_dim_description,
       d.tiers,
       d.montant_depense,
       1 as depense_count
from {{ ref('stg_depense') }} d
left join {{ ref('dim_sous_categorie') }} sc on d.sous_categorie_depense = sc.sous_categorie
left join {{ ref('dim_description') }}    de on d.description_depense = de.description_depense