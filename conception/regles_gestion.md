# Règles de gestion

## 1. Gestion des livreurs

- RG1 : Chaque livreur possède un identifiant unique.
- RG2 : Un livreur peut utiliser différentes motos d'un jour à l'autre.
- RG3 : Un livreur ne peut pas changer de moto pendant une tournée.
- RG4 : Un livreur peut effectuer plusieurs tournées, selon les besoins de livraison.

## 2. Gestion des motos

- RG5 : Chaque moto possède un identifiant unique.
- RG6 : Une moto peut être utilisée par différents livreurs selon les jours.
- RG7 : Une moto en panne ne peut pas être utilisée pour une tournée.

## 3. Gestion des dépôts et des zones

- RG8 : Chaque dépôt possède un identifiant unique.
- RG9 : Chaque zone de livraison possède un identifiant unique.
- RG10 : La distance est définie en kilomètres pour chaque couple dépôt-zone.


## 4. Gestion des tournées

- RG11 : Chaque tournée possède un identifiant unique.
- RG12 : Une tournée est associée à un seul livreur.
- RG13 : Une tournée utilise une seule moto.
- RG14 : Une tournée possède un dépôt de départ et une zone de livraison.
- RG15 : Chaque tournée enregistre sa date de début, sa date de fin, sa recette et le carburant consommé.

## 5. Gestion des pannes

- RG16 : Une moto peut avoir plusieurs pannes au cours de son utilisation.
- RG17 : Chaque panne possède une date de début et une date de fin.

## 6. Gestion des salaires

- RG18 : Chaque moto possède un montant minimum de versement.
- RG19 : Le calcul du salaire utilise les pourcentages de 25 % et de 8 %.
- RG20 : Les paramètres de salaire sont historisés afin de conserver les anciennes valeurs.