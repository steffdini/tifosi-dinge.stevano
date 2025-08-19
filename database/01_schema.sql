-- Script de création du schéma de la base de données Tifosi

-- Utilisation de la base de données 'tifosi'
USE tifosi;

-- Table Marque
-- Contient les informations sur les marques de boissons.
CREATE TABLE IF NOT EXISTS Marque (
    id_marque INT PRIMARY KEY AUTO_INCREMENT COMMENT 'Identifiant unique de la marque',
    nom_marque VARCHAR(255) NOT NULL UNIQUE COMMENT 'Nom de la marque (doit être unique)'
);

-- Table Boisson
-- Contient les informations sur les boissons disponibles, avec une référence à leur marque.
CREATE TABLE IF NOT EXISTS Boisson (
    id_boisson INT PRIMARY KEY AUTO_INCREMENT COMMENT 'Identifiant unique de la boisson',
    nom_boisson VARCHAR(255) NOT NULL UNIQUE COMMENT 'Nom de la boisson (doit être unique)',
    id_marque INT NOT NULL COMMENT 'Clé étrangère vers la table Marque',
    FOREIGN KEY (id_marque) REFERENCES Marque(id_marque)
        ON DELETE RESTRICT ON UPDATE CASCADE -- Empêche la suppression d'une marque si des boissons y sont associées, met à jour en cascade l'ID de la marque
);

-- Table Ingredient
-- Contient la liste de tous les ingrédients disponibles.
CREATE TABLE IF NOT EXISTS Ingredient (
    id_ingredient INT PRIMARY KEY AUTO_INCREMENT COMMENT 'Identifiant unique de l ingredient',
    nom_ingredient VARCHAR(255) NOT NULL UNIQUE COMMENT 'Nom de l ingredient (doit être unique)'
);

-- Table Focaccia
-- Contient les informations sur les focaccias proposées, y compris leur prix.
CREATE TABLE IF NOT EXISTS Focaccia (
    id_focaccia INT PRIMARY KEY AUTO_INCREMENT COMMENT 'Identifiant unique de la focaccia',
    nom_focaccia VARCHAR(255) NOT NULL UNIQUE COMMENT 'Nom de la focaccia (doit être unique)',
    prix DECIMAL(10, 2) NOT NULL COMMENT 'Prix de la focaccia (format 10,2 pour deux décimales)'
);

-- Table de liaison Focaccia_Ingredient
-- Gère la relation plusieurs-à-plusieurs entre Focaccia et Ingredient.
-- Elle stocke également la quantité de chaque ingrédient pour une focaccia donnée.
CREATE TABLE IF NOT EXISTS Focaccia_Ingredient (
    id_focaccia INT NOT NULL COMMENT 'Clé étrangère vers la table Focaccia',
    id_ingredient INT NOT NULL COMMENT 'Clé étrangère vers la table Ingredient',
    quantite DECIMAL(10, 2) NOT NULL COMMENT 'Quantité de l ingredient dans la focaccia',
    PRIMARY KEY (id_focaccia, id_ingredient), -- Clé primaire composite pour assurer l unicité de la paire focaccia-ingrédient
    FOREIGN KEY (id_focaccia) REFERENCES Focaccia(id_focaccia)
        ON DELETE CASCADE ON UPDATE CASCADE, -- Supprime les entrées de liaison si la focaccia est supprimée, met à jour en cascade l'ID de la focaccia
    FOREIGN KEY (id_ingredient) REFERENCES Ingredient(id_ingredient)
        ON DELETE RESTRICT ON UPDATE CASCADE -- Empêche la suppression d'un ingrédient s'il est utilisé dans une focaccia, met à jour en cascade l'ID de l'ingrédient
);


