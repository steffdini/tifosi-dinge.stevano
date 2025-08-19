-- Script de configuration initiale de la base de données Tifosi

-- Création de la base de données 'tifosi' si elle n'existe pas
CREATE DATABASE IF NOT EXISTS tifosi;

-- Utilisation de la base de données 'tifosi'
USE tifosi;

-- Création de l'utilisateur 'tifosi' et attribution d'un mot de passe
-- L'utilisateur est créé pour se connecter depuis 'localhost'
CREATE USER IF NOT EXISTS 'tifosi'@'localhost' IDENTIFIED BY 'password';

-- Attribution de tous les privilèges sur la base de données 'tifosi' à l'utilisateur 'tifosi'
-- Cela inclut les droits de SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, ALTER, etc.
GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi'@'localhost';

-- Rechargement des privilèges pour que les changements prennent effet immédiatement
FLUSH PRIVILEGES;

-- Note sur la sécurité :
-- Pour un environnement de production, il est recommandé de :
-- 1. Utiliser un mot de passe fort et complexe.
-- 2. Attribuer des privilèges plus granulaires (minimum nécessaire) plutôt que ALL PRIVILEGES.
-- 3. Restreindre l'accès à l'utilisateur à des adresses IP spécifiques si possible.


