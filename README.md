# iDépense – Pipeline dbt + Snowflake + Power BI

Projet de suivi des dépenses réalisé en M2 MIAGE (Data & BI, Université de Rennes).

## Architecture
- **Source** : fichier Excel de saisie des dépenses
- **Staging** : dédoublonnage et contrôle qualité (lignes rejetées isolées dans des modèles `*_rejected`)
- **Silver** : modèle en étoile – `fact_depense`, `dim_sous_categorie`, `dim_description`
- **Gold** : tables exposées à Power BI (fait en chargement incrémental)
- **Tests dbt** : unicité, non-nullité, intégrité référentielle fait → dimensions

## Tableau de bord Power BI
KPI (total, dépense moyenne, part des dépenses fixes, nombre de dépenses), répartition par catégorie et sous-catégorie, évolution mensuelle, top 5 des tiers.
Aperçu : [docs/tableau_de_bord_idepense.pdf](docs/tableau_de_bord_idepense.pdf) · Thème : `docs/theme_powerbi.json`

## Lancer le projet
    dbt run
    dbt test

Le fichier `profiles.yml` (connexion Snowflake) n'est pas versionné.

![Aperçu du tableau de bord](docs/apercu.png)
