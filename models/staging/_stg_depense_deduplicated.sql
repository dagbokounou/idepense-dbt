with cleaned_depense as (
select nullif(trim(numero_depense), '') as numero_depense,
       try_to_date(substr(trim(date_depense), 5, 6) || ' ' || right(trim(date_depense), 4), 'MON DD YYYY') as date_depense,
       nullif(trim(description_depense), '') as description_depense,
       nullif(trim(categorie_depense), '') as categorie_depense,
       nullif(trim(sous_categorie_depense), '') as sous_categorie_depense,
       nullif(trim(tiers), '') as tiers,
       try_to_number(replace(trim(montant_depense), ',', '.'), 10, 2) as montant_depense
from {{ source('ods', 'DEPENSE') }})
select c.*,
       case when s.sous_categorie is null then 1 else 0 end as sous_categorie_inconnue,
       row_number() over (partition by c.numero_depense order by c.numero_depense) as rn,
       row_number() over (partition by c.date_depense, c.description_depense, c.tiers, c.montant_depense
                          order by c.numero_depense) as rn_fonctionnel
from cleaned_depense c
left join {{ ref('stg_sous_categorie') }} s on c.sous_categorie_depense = s.sous_categorie