# Base de données Tifosi - Restaurant de Street-Food Italien

Ce projet contient la conception et l'implémentation d'une base de données MySQL pour le restaurant Tifosi, spécialisé dans la street-food italienne. Il a été développé en réponse à la mission de créer une base de données dynamique pour gérer les informations sur les focaccias, les ingrédients, les marques et les boissons.

## Objectifs du projet

Les objectifs principaux de ce projet sont de :

- Recenser et organiser les informations relatives au domaine de la restauration rapide italienne.
- Construire une organisation physique des données robuste et cohérente.
- Fournir les instructions nécessaires pour la création, la modification et la suppression de la base de données.
- Permettre l'exécution de requêtes SQL de complexité variable pour l'analyse des données.

Ce projet s'aligne avec les compétences requises pour un Développeur Web, notamment la mise en place d'une base de données relationnelle et la maîtrise d'un langage de requête de type SQL.

## Structure du projet

Le projet est organisé selon la structure de dossiers suivante pour faciliter la navigation et la gestion des fichiers :

```
tifosi/
├── README.md                      # Documentation du projet (objectif, installation, usage)
├── .gitignore                    # Fichiers à ignorer dans GitHub (logs, .xlsx, etc.)
├── data/                         # Données converties depuis les fichiers Excel (.csv)
│   ├── marque.csv
│   ├── boisson.csv
│   ├── focaccia.csv
│   ├── ingredient.csv
│   └── focaccia_ingredient.csv   # (optionnel) si tu veux importer les compositions via CSV
├── database/                     # Tous les scripts SQL du projet
│   ├── 00_setup.sql              # Création de la base + utilisateur MySQL
│   ├── 01_schema.sql             # Création des tables et relations
│   ├── 02_seed_from_csv.sql      # Import des données depuis les fichiers CSV
│   ├── 02_seed_manual.sql        # Insertion manuelle (si tu ne veux pas utiliser les CSV)
│   └── 03_tests.sql              # Les 10 requêtes SQL demandées + commentaires
├── docs/                         # Documentation technique ou visuelle (optionnel)
│   └── erd_notes.md              # Notes sur le modèle relationnel ou diagramme
└── tifosi.code-workspace         # (optionnel) fichier de configuration VS Code
```

## Contenu des fichiers

### `README.md`
Ce fichier fournit une vue d'ensemble du projet, ses objectifs, sa structure, et des instructions détaillées pour l'installation et l'utilisation.

### `.gitignore`
Ce fichier spécifie les fichiers et dossiers à ignorer par Git, tels que les fichiers temporaires, les logs, et les fichiers sources Excel (`.xlsx`).

### `data/`
Ce répertoire contient les versions CSV des données originales fournies. Ces fichiers sont utilisés pour l'importation des données dans la base de données.

- `marque.csv` : Données sur les marques de boissons.
- `boisson.csv` : Données sur les boissons.
- `focaccia.csv` : Données sur les focaccias.
- `ingredient.csv` : Données sur les ingrédients.
- `focaccia_ingredient.csv` : (Optionnel) Un fichier CSV qui pourrait être généré pour importer les compositions des focaccias si une approche automatisée est préférée.

### `database/`
Ce répertoire contient tous les scripts SQL nécessaires à la gestion de la base de données.

- `00_setup.sql` : Ce script est responsable de la création de la base de données `tifosi` et de la configuration d'un utilisateur `tifosi` avec les privilèges nécessaires. Il assure une configuration initiale propre et sécurisée de l'environnement de la base de données.

  ```sql
  -- Création de la base de données 'tifosi' si elle n'existe pas
  CREATE DATABASE IF NOT EXISTS tifosi;

  -- Utilisation de la base de données 'tifosi'
  USE tifosi;

  -- Création de l'utilisateur 'tifosi' et attribution d'un mot de passe
  CREATE USER IF NOT EXISTS 'tifosi'@'localhost' IDENTIFIED BY 'password';

  -- Attribution de tous les privilèges sur la base de données 'tifosi' à l'utilisateur 'tifosi'
  GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi'@'localhost';

  -- Rechargement des privilèges
  FLUSH PRIVILEGES;
  ```

- `01_schema.sql` : Ce script définit la structure de toutes les tables de la base de données (`Marque`, `Boisson`, `Ingredient`, `Focaccia`, `Focaccia_Ingredient`). Il inclut les définitions des colonnes, les types de données, les clés primaires, les clés étrangères et les contraintes d'intégrité (NOT NULL, UNIQUE) pour garantir la cohérence et la validité des données.

  ```sql
  -- Exemple de création de table (extrait)
  CREATE TABLE IF NOT EXISTS Marque (
      id_marque INT PRIMARY KEY AUTO_INCREMENT,
      nom_marque VARCHAR(255) NOT NULL UNIQUE
  );
  ```

- `02_seed_from_csv.sql` : Ce script est conçu pour importer les données de test dans les tables de la base de données à partir des fichiers CSV situés dans le répertoire `data/`. Il est utile pour peupler rapidement la base avec un grand volume de données.

  ```sql
  -- Exemple d'insertion de données (extrait)
  INSERT INTO Marque (id_marque, nom_marque) VALUES
  (1, 'Coca-cola'),
  (2, 'Cristalline');
  ```

- `02_seed_manual.sql` : Ce script contient les instructions SQL pour l'insertion manuelle des données de test. Il est fourni comme alternative au script `02_seed_from_csv.sql`, notamment pour les données complexes comme les relations `Focaccia_Ingredient` qui nécessitent une logique spécifique pour l'extraction des quantités.

  ```sql
  -- Exemple d'insertion manuelle (extrait)
  INSERT INTO Focaccia_Ingredient (id_focaccia, id_ingredient, quantite) VALUES
  (1, 5, 200),  -- Base tomate pour Mozaccia
  (1, 25, 50);  -- Mozarella pour Mozaccia
  ```

- `03_tests.sql` : Ce script contient les 10 requêtes SQL spécifiées dans la mission pour vérifier la fonctionnalité et l'intégrité de la base de données. Chaque requête est accompagnée de commentaires expliquant son but, le résultat attendu, et un espace pour noter le résultat obtenu et les éventuels écarts.

  ```sql
  -- 1. Afficher la liste des noms des focaccias par ordre alphabétique croissant
  -- But: Vérifier le tri alphabétique des noms de focaccias.
  SELECT nom_focaccia FROM Focaccia ORDER BY nom_focaccia ASC;
  ```

### `docs/`
Ce répertoire est destiné à contenir toute documentation technique ou visuelle supplémentaire, comme des diagrammes de relations entité-association (ERD) ou des notes sur la conception du modèle relationnel.

- `erd_notes.md` : Notes ou explications sur le modèle de données relationnel.

### `tifosi.code-workspace` (Optionnel)
Ce fichier est une configuration de l'espace de travail pour Visual Studio Code, facilitant l'ouverture et la gestion du projet avec les extensions et paramètres recommandés.

## Modèle de données

Le modèle de données relationnel est conçu pour représenter les entités clés du restaurant Tifosi et leurs relations :

- **Marque** : Table pour stocker les informations sur les marques de boissons. Chaque marque a un `id_marque` unique et un `nom_marque`.
- **Boisson** : Table pour les boissons, avec un `id_boisson`, un `nom_boisson`, et une clé étrangère `id_marque` qui référence la table `Marque`.
- **Ingredient** : Table pour lister tous les ingrédients disponibles, avec un `id_ingredient` unique et un `nom_ingredient`.
- **Focaccia** : Table pour les différentes focaccias, avec un `id_focaccia`, un `nom_focaccia`, et un `prix`.
- **Focaccia_Ingredient** : Une table de liaison (many-to-many) qui connecte les `Focaccia` et les `Ingredient`. Elle contient `id_focaccia`, `id_ingredient` (formant une clé primaire composite) et `quantite` pour spécifier la quantité de chaque ingrédient dans une focaccia donnée.

## Installation et utilisation

Pour mettre en place et utiliser la base de données Tifosi, suivez les étapes ci-dessous :

1.  **Prérequis** : Assurez-vous d'avoir MySQL Server installé et configuré sur votre système.

2.  **Cloner le dépôt** (si applicable) : Si ce projet est hébergé sur un dépôt Git, clonez-le sur votre machine locale.

    ```bash
    git clone <URL_DU_DEPOT>
    cd tifosi
    ```

3.  **Créer la base de données et l'utilisateur** :
    Exécutez le script `00_setup.sql` pour créer la base de données `tifosi` et l'utilisateur `tifosi`.

    ```bash
    mysql -u votre_utilisateur_mysql -p < database/00_setup.sql
    ```
    Remplacez `votre_utilisateur_mysql` par un utilisateur MySQL ayant les droits de créer des bases de données et des utilisateurs (souvent `root`).

4.  **Créer le schéma de la base de données** :
    Exécutez le script `01_schema.sql` pour créer toutes les tables et définir les relations.

    ```bash
    mysql -u tifosi -p < database/01_schema.sql
    ```
    Lorsque vous y êtes invité, entrez le mot de passe `password` pour l'utilisateur `tifosi`.

5.  **Insérer les données de test** :
    Vous avez le choix entre deux méthodes pour insérer les données :

    -   **Depuis les fichiers CSV (recommandé)** : Exécutez le script `02_seed_from_csv.sql`. Ce script utilise les données pré-converties en CSV dans le dossier `data/`.

        ```bash
        mysql -u tifosi -p < database/02_seed_from_csv.sql
        ```

    -   **Insertion manuelle** : Si vous préférez une insertion directe via SQL (utile pour les données complexes ou si l'import CSV pose problème), exécutez le script `02_seed_manual.sql`.

        ```bash
        mysql -u tifosi -p < database/02_seed_manual.sql
        ```

6.  **Exécuter les requêtes de test** :
    Une fois la base de données peuplée, exécutez le script `03_tests.sql` pour vérifier le bon fonctionnement et les résultats des requêtes.

    ```bash
    mysql -u tifosi -p < database/03_tests.sql
    ```
    Les résultats s'afficheront dans votre terminal. Vous pourrez les comparer avec les résultats attendus mentionnés dans le script.

## Sécurité et contraintes

La conception du schéma intègre plusieurs aspects de sécurité et de contraintes d'intégrité pour assurer la fiabilité des données :

-   **Contraintes `NOT NULL`** : Appliquées aux champs essentiels pour garantir qu'aucune donnée critique ne soit manquante.
-   **Contraintes `UNIQUE`** : Utilisées pour empêcher les doublons sur des champs comme les noms de marques, de boissons, d'ingrédients et de focaccias, assurant ainsi l'unicité des enregistrements.
-   **Clés étrangères (`FOREIGN KEY`)** : Établissent des relations entre les tables et maintiennent l'intégrité référentielle. Les options `ON DELETE RESTRICT`, `ON DELETE CASCADE`, `ON UPDATE CASCADE` sont utilisées pour définir le comportement de la base de données lors de la suppression ou de la mise à jour des enregistrements liés.
-   **Utilisateur dédié** : Un utilisateur `tifosi` est créé avec un mot de passe spécifique et des privilèges limités à la base de données `tifosi`, ce qui est une bonne pratique de sécurité pour éviter l'accès non autorisé à d'autres bases de données sur le même serveur.

## Données sources

Les données utilisées pour peupler cette base de données proviennent des fichiers Excel originaux fournis :

-   `focaccia.xlsx` : Contient les informations sur les focaccias, leurs prix et la liste de leurs ingrédients.
-   `ingredient.xlsx` : Liste exhaustive des ingrédients disponibles.
-   `boisson.xlsx` : Détails sur les boissons proposées.
-   `marque.xlsx` : Informations sur les marques des boissons.

Ces fichiers ont été convertis en format CSV et sont stockés dans le répertoire `data/` pour faciliter l'importation dans la base de données.

---

*Ce projet a été généré par Manus AI.*

