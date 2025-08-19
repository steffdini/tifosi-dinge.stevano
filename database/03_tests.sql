-- Requêtes de test pour la base de données Tifosi

USE tifosi;

-- 1. Afficher la liste des noms des focaccias par ordre alphabétique croissant
-- But: Vérifier le tri alphabétique des noms de focaccias.
-- Résultat attendu: Liste des noms de focaccias triés par ordre alphabétique.
-- Résultat obtenu: (À remplir après exécution de la requête)
SELECT nom_focaccia FROM Focaccia ORDER BY nom_focaccia ASC;

-- 2. Afficher le nombre total d'ingrédients
-- But: Compter le nombre total d'ingrédients uniques enregistrés.
-- Résultat attendu: Le nombre total d'ingrédients dans la table Ingredient.
-- Résultat obtenu: (À remplir après exécution de la requête)
SELECT COUNT(id_ingredient) FROM Ingredient;

-- 3. Afficher le prix moyen des focaccias
-- But: Calculer le prix moyen de toutes les focaccias disponibles.
-- Résultat attendu: La moyenne des prix de toutes les focaccias.
-- Résultat obtenu: (À remplir après exécution de la requête)
SELECT AVG(prix) FROM Focaccia;

-- 4. Afficher la liste des boissons avec leur marque, triée par nom de boisson
-- But: Joindre les tables Boisson et Marque pour afficher les boissons et leurs marques respectives, triées par nom de boisson.
-- Résultat attendu: Liste des boissons et de leurs marques, triée alphabétiquement par nom de boisson.
-- Résultat obtenu: (À remplir après exécution de la requête)
SELECT B.nom_boisson, M.nom_marque
FROM Boisson B
JOIN Marque M ON B.id_marque = M.id_marque
ORDER BY B.nom_boisson ASC;

-- 5. Afficher la liste des ingrédients pour une Raclaccia
-- But: Récupérer tous les ingrédients spécifiques qui composent la focaccia 'Raclaccia', avec leurs quantités.
-- Résultat attendu: Liste des ingrédients et quantités pour la focaccia 'Raclaccia'.
-- Résultat obtenu: (À remplir après exécution de la requête)
SELECT I.nom_ingredient, FI.quantite
FROM Focaccia F
JOIN Focaccia_Ingredient FI ON F.id_focaccia = FI.id_focaccia
JOIN Ingredient I ON FI.id_ingredient = I.id_ingredient
WHERE F.nom_focaccia = 'Raclaccia';

-- 6. Afficher le nom et le nombre d'ingrédients pour chaque focaccia
-- But: Compter le nombre d'ingrédients associés à chaque focaccia et afficher le nom de la focaccia.
-- Résultat attendu: Chaque nom de focaccia avec le compte de ses ingrédients.
-- Résultat obtenu: (À remplir après exécution de la requête)
SELECT F.nom_focaccia, COUNT(FI.id_ingredient) AS nombre_ingredients
FROM Focaccia F
LEFT JOIN Focaccia_Ingredient FI ON F.id_focaccia = FI.id_focaccia
GROUP BY F.nom_focaccia
ORDER BY F.nom_focaccia;

-- 7. Afficher le nom de la focaccia qui a le plus d'ingrédients
-- But: Identifier la focaccia qui contient le plus grand nombre d'ingrédients différents.
-- Résultat attendu: Le nom de la focaccia ayant le plus d'ingrédients.
-- Résultat obtenu: (À remplir après exécution de la requête)
SELECT F.nom_focaccia
FROM Focaccia F
JOIN Focaccia_Ingredient FI ON F.id_focaccia = FI.id_focaccia
GROUP BY F.nom_focaccia
ORDER BY COUNT(FI.id_ingredient) DESC
LIMIT 1;

-- 8. Afficher la liste des focaccia qui contiennent de l'ail
-- But: Filtrer les focaccias pour trouver celles qui incluent l'ingrédient 'Ail'.
-- Résultat attendu: Liste des noms de focaccias contenant de l'ail.
-- Résultat obtenu: (À remplir après exécution de la requête)
SELECT F.nom_focaccia
FROM Focaccia F
JOIN Focaccia_Ingredient FI ON F.id_focaccia = FI.id_focaccia
JOIN Ingredient I ON FI.id_ingredient = I.id_ingredient
WHERE I.nom_ingredient = 'Ail';

-- 9. Afficher la liste des ingrédients inutilisés
-- But: Identifier les ingrédients qui sont enregistrés mais ne sont utilisés dans aucune focaccia.
-- Résultat attendu: Liste des noms d'ingrédients qui n'apparaissent dans aucune composition de focaccia.
-- Résultat obtenu: (À remplir après exécution de la requête)
SELECT I.nom_ingredient
FROM Ingredient I
LEFT JOIN Focaccia_Ingredient FI ON I.id_ingredient = FI.id_ingredient
WHERE FI.id_ingredient IS NULL;

-- 10. Afficher la liste des focaccia qui n'ont pas de champignons
-- But: Filtrer les focaccias pour trouver celles qui ne contiennent pas l'ingrédient 'Champignon'.
-- Résultat attendu: Liste des noms de focaccias qui ne contiennent pas de champignons.
-- Résultat obtenu: (À remplir après exécution de la requête)
SELECT F.nom_focaccia
FROM Focaccia F
WHERE F.id_focaccia NOT IN (
    SELECT FI.id_focaccia
    FROM Focaccia_Ingredient FI
    JOIN Ingredient I ON FI.id_ingredient = I.id_ingredient
    WHERE I.nom_ingredient = 'Champignon'
);


