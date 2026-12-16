# Projet La Remise – Base de données SQL

## 1. Présentation du projet

Ce projet consiste à concevoir et exploiter une base de données relationnelle pour l'association **La Remise**, une ressourcerie.

L'objectif est de centraliser les informations liées aux activités de l'association et de faciliter leur exploitation.

La base de données doit donc permettre de produire facilement des indicateurs et des statistiques pour faciliter le suivi de l'activité et la réalisation des bilans.

## 2. Objectifs

Le projet vise à répondre à dix questions métier concernant notamment :

- Les dépôts et le poids des objets collectés.
- Les objets actuellement en rayon.
- Les ventes et le chiffre d'affaires par catégorie.
- Le temps consacré aux réparations.
- Le taux de réussite des réparations.
- L'activité des bénévoles.
- Le poids des objets détournés de la déchetterie.
- La participation aux ateliers.

## 3. Technologies utilisées

- **SGBD :** PostgreSQL
- **IDE :** Visual Studio Code
- **Langage :** SQL
Conteneurisation : Docker
Orchestration des conteneurs : Docker Compose

La structure de la base de données et les données de test ont été créées avec l'aide de Claude, à partir des consignes du projet.

## 4. Structure de la base de données

La base de données est organisée autour de plusieurs tables :

- `personne` : informations sur les personnes.
- `benevole` : informations sur les bénévoles.
- `competence` et `benevole_competence` : compétences des bénévoles.
- `objet` : informations sur les objets collectés.
- `depot` : suivi des dépôts.
- `categorie` : catégories des objets.
- `vente` : informations sur les ventes.
- `atelier` et `inscription_atelier` : gestion des ateliers et des inscriptions.
- `reparation` : suivi des réparations.

Les relations entre les tables sont assurées par des clés primaires et des clés étrangères.

Les schémas conceptuel et relationnel sont fournis avec le projet.

## 5. Installation et utilisation

### Prérequis

- Installer PostgreSQL.
- Installer Visual Studio Code.
- Installer l'extension **SQLTools** et son pilote PostgreSQL dans VS Code.
- Docker

### Démarrage de la base de données

À la racine du projet, lancer :

docker compose up -d

Cette commande démarre les services définis dans le fichier compose.yaml ou docker-compose.yml.

Pour vérifier que le conteneur fonctionne :

docker compose ps

Pour arrêter les services :

docker compose down

### Connexion à PostgreSQL

Configurer une connexion PostgreSQL dans SQLTools depuis VS Code, en utilisant les paramètres définis dans le fichier Docker Compose (hôte, port, utilisateur, mot de passe et nom de la base).

### Connexion à la base de données

1. Créer une base de données PostgreSQL.
2. Ouvrir VS Code.
3. Configurer une connexion PostgreSQL dans SQLTools.
4. Renseigner les informations de connexion à la base.

### Création et alimentation de la base

Exécuter dans l'ordre :

1. Le script de création des tables et des types.
2. Le script d'insertion des données.

### Exécution des requêtes

Ouvrir le fichier SQL contenant les requêtes, sélectionner la requête souhaitée et l'exécuter avec SQLTools sur la connexion active.

## 6. Exploitation des données

Les requêtes SQL permettent de répondre aux dix questions métier et d'obtenir des indicateurs utiles au suivi de l'activité de La Remise.

Elles utilisent notamment les jointures, les filtres, les regroupements et les fonctions d'agrégation (`COUNT`, `SUM`).

## 7. Conclusion

Ce projet permet de structurer les données de La Remise et de faciliter leur exploitation grâce à SQL. Il répond au besoin de produire plus rapidement des chiffres fiables pour le suivi de l'activité et les bilans de l'association.