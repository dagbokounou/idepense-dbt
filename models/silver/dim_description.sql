with descriptions as (
    select distinct description_depense
    from {{ ref('stg_depense') }}
)
select
    row_number() over (order by description_depense) as id_dim_description,
    description_depense
from descriptions