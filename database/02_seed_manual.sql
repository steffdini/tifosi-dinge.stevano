-- Script d'insertion manuelle des données pour les tables Focaccia et Focaccia_Ingredient

USE tifosi;

-- Insertion des données dans la table Focaccia
INSERT INTO Focaccia (id_focaccia, nom_focaccia, prix) VALUES
(1, 'Mozaccia', 9.80),
(2, 'Gorgonzollaccia', 10.80),
(3, 'Raclaccia', 8.90),
(4, 'Emmentalaccia', 9.80),
(5, 'Tradizione', 8.90),
(6, 'Hawaienne', 11.20),
(7, 'Américaine', 10.80),
(8, 'Paysanne', 12.80);

-- Insertion des données dans la table Focaccia_Ingredient
INSERT INTO Focaccia_Ingredient (id_focaccia, id_ingredient, quantite) VALUES
-- Mozaccia (id=1): Base tomate, Mozarella, cresson, jambon fumé, ail, artichaut, champignon, parmesan, poivre, olive noire
(1, 5, 200),  -- Base tomate
(1, 25, 50),  -- Mozarella
(1, 9, 20),   -- cresson
(1, 13, 80),  -- jambon fumé
(1, 1, 2),    -- ail
(1, 3, 20),   -- artichaut
(1, 7, 40),   -- champignon
(1, 18, 50),  -- parmesan
(1, 20, 1),   -- poivre
(1, 16, 20),  -- olive noire

-- Gorgonzollaccia (id=2): Base tomate, Gorgonzola, cresson, ail, champignon, parmesan, poivre, olive noire
(2, 5, 200),  -- Base tomate
(2, 11, 50),  -- Gorgonzola
(2, 9, 20),   -- cresson
(2, 1, 2),    -- ail
(2, 7, 40),   -- champignon
(2, 18, 50),  -- parmesan
(2, 20, 1),   -- poivre
(2, 16, 20),  -- olive noire

-- Raclaccia (id=3): Base tomate, raclette, cresson, ail, champignon, parmesan, poivre
(3, 5, 200),  -- Base tomate
(3, 22, 50),  -- raclette
(3, 9, 20),   -- cresson
(3, 1, 2),    -- ail
(3, 7, 40),   -- champignon
(3, 18, 50),  -- parmesan
(3, 20, 1),   -- poivre

-- Emmentalaccia (id=4): Base crème, Emmental, cresson, champignon, parmesan, poivre, oignon
(4, 6, 200),  -- Base crème
(4, 10, 50),  -- Emmental
(4, 9, 20),   -- cresson
(4, 7, 40),   -- champignon
(4, 18, 50),  -- parmesan
(4, 20, 1),   -- poivre
(4, 15, 20),  -- oignon

-- Tradizione (id=5): Base tomate, Mozarella, cresson, jambon cuit, champignon(80), parmesan, poivre, olive noire(10), olive verte(10)
(5, 5, 200),  -- Base tomate
(5, 25, 50),  -- Mozarella
(5, 9, 20),   -- cresson
(5, 12, 80),  -- jambon cuit
(5, 7, 80),   -- champignon (80)
(5, 18, 50),  -- parmesan
(5, 20, 1),   -- poivre
(5, 16, 10),  -- olive noire (10)
(5, 17, 10),  -- olive verte (10)

-- Hawaienne (id=6): Base tomate, Mozarella, cresson, bacon, ananas, piment, parmesan, poivre, olive noire
(6, 5, 200),  -- Base tomate
(6, 25, 50),  -- Mozarella
(6, 9, 20),   -- cresson
(6, 4, 80),   -- bacon
(6, 2, 40),   -- ananas
(6, 19, 2),   -- piment
(6, 18, 50),  -- parmesan
(6, 20, 1),   -- poivre
(6, 16, 20),  -- olive noire

-- Américaine (id=7): Base tomate, Mozarella, cresson, bacon, pomme de terre(40), parmesan, poivre, olive noire
(7, 5, 200),  -- Base tomate
(7, 25, 50),  -- Mozarella
(7, 9, 20),   -- cresson
(7, 4, 80),   -- bacon
(7, 21, 40),  -- pomme de terre (40)
(7, 18, 50),  -- parmesan
(7, 20, 1),   -- poivre
(7, 16, 20),  -- olive noire

-- Paysanne (id=8): Base crème, Chèvre, cresson, pomme de terre, jambon fumé, ail, artichaut, champignon, parmesan, poivre, olive noire, œuf
(8, 6, 200),  -- Base crème
(8, 8, 50),   -- Chèvre
(8, 9, 20),   -- cresson
(8, 21, 80),  -- pomme de terre
(8, 13, 80),  -- jambon fumé
(8, 1, 2),    -- ail
(8, 3, 20),   -- artichaut
(8, 7, 40),   -- champignon
(8, 18, 50),  -- parmesan
(8, 20, 1),   -- poivre
(8, 16, 20),  -- olive noire
(8, 14, 50);

-- Réactiver les vérifications de clés étrangères
SET FOREIGN_KEY_CHECKS = 1;


