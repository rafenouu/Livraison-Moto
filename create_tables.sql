CREATE DATABASE IF NOT EXISTS livraison_moto

USE livraison_moto;

CREATE TABLE livreurs (
    id_livreur INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    telephone VARCHAR(30) NULL UNIQUE
)

-- Table des motos (RG5)
CREATE TABLE motos (
    id_moto INT AUTO_INCREMENT PRIMARY KEY,
    immatriculation VARCHAR(30) NOT NULL UNIQUE,
    marque_modele VARCHAR(100) NULL
)

CREATE TABLE distances (
    id_distance INT AUTO_INCREMENT PRIMARY KEY,
    distance_kilometre  DECIMAL(12,2)
)


-- Table des dépôts de départ (RG8)
CREATE TABLE depots (
    id_depot INT AUTO_INCREMENT PRIMARY KEY,
    nom_depot VARCHAR(100) NOT NULL UNIQUE,
    adresse VARCHAR(255) NULL
)

-- Table des zones de livraison (RG9)
CREATE TABLE zones (
    id_zone INT AUTO_INCREMENT PRIMARY KEY,
    nom_zone VARCHAR(100) NOT NULL UNIQUE
)

-- Table des tournées (RG2, RG3, RG4, RG6, RG7, RG11 à RG15)
CREATE TABLE tournees (
    id_tournee INT AUTO_INCREMENT PRIMARY KEY,
    date_debut DATE NOT NULL,
    date_fin DATE NULL,
    recette DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    carburant DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    id_moto INT NOT NULL,
    id_livreur INT NOT NULL,
    id_depot INT NOT NULL,
    id_zone INT NOT NULL
)

-- Table des pannes de moto (RG7, RG16, RG17)
CREATE TABLE pannes_moto (
    id_panne INT AUTO_INCREMENT PRIMARY KEY,
    id_moto INT NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE NULL
)

-- Paramètres du salaire historisés par moto et date d'effet (RG18, RG19, RG20)
CREATE TABLE parametres_salaire (
    id_parametre INT AUTO_INCREMENT PRIMARY KEY,
    versement_min DECIMAL(12,2) NOT NULL,
    taux_25 DECIMAL(5,2) NOT NULL DEFAULT 25.00,
    taux_8 DECIMAL(5,2) NOT NULL DEFAULT 8.00
)

ALTER TABLE tournees
    ADD CONSTRAINT fk_tournee_moto FOREIGN KEY (id_moto) REFERENCES motos(id_moto),
    ADD CONSTRAINT fk_tournee_livreur FOREIGN KEY (id_livreur) REFERENCES livreurs(id_livreur),
    ADD CONSTRAINT fk_tournee_depot FOREIGN KEY (id_depot) REFERENCES depots(id_depot),
    ADD CONSTRAINT fk_tournee_zone FOREIGN KEY (id_zone) REFERENCES zones(id_zone);

ALTER TABLE pannes_moto
    ADD CONSTRAINT fk_panne_moto FOREIGN KEY (id_moto) REFERENCES motos(id_moto);

