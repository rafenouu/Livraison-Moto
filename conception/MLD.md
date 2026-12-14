# MODÈLE LOGIQUE DE DONNÉES (MLD)

## 1. Table LIVREUR

LIVREUR(
- id_livreur (PK)
- nom
- prenom
- telephone
)

## 2. Table MOTO

MOTO(
- id_moto (PK)
- immatriculation
- marque
)

## 3. Table DEPOT

DEPOT(
- id_depot (PK)
- nom
- adresse
)

## 4. Table ZONE

ZONE(
- id_zone (PK)
- nom_zone
)

## 5. Table DISTANCE

DISTANCE(

- id_zone (PK, FK)
- distance_km
)



## 6. Table TOURNEE

TOURNEE(
- id_tournee (PK)
- date_debut
- date_fin
- recette
- carburant
- id_livreur (FK)
- id_moto (FK)
- id_depot (FK)
- id_zone (FK)
)

## 7. Table PANNE

PANNE(
- id_panne (PK)
- date_debut
- date_fin

)

## 8. Table PARAMETRE_SALAIRE

PARAMETRE_SALAIRE(
- id_parametre (PK)
- versement_minimum
- taux_25
- taux_8
- date_debut
- date_fin
)