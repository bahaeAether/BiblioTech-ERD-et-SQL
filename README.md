# BiblioTech — Gestion d'une médiathèque

## Présentation

BiblioTech est un projet de conception et d'implémentation d'une base de données relationnelle pour une médiathèque.

L'objectif est de centraliser la gestion des adhérents, des ouvrages, des catégories et des prêts dans une base de données fiable, structurée et interrogeable. Cette base constitue également le socle de données d'une future application web.

## Technologies utilisées

- **SGBD :** PostgreSQL 17
- **Conteneurisation :** Docker et Docker Compose
- **Langage :** SQL
- **Modélisation :** dbdiagram.io
- **Versionnement :** Git et GitHub

## Modèle de données

La base de données contient cinq tables :

| Table | Rôle |
|---|---|
| `adherent` | Informations des adhérents et leur statut |
| `ouvrage` | Informations des ouvrages et quantités disponibles |
| `categorie` | Catégories des ouvrages |
| `pret` | Historique des prêts et des retours |
| `ouvrage_categorie` | Table pivot entre les ouvrages et les catégories |

### Relations principales

- Un adhérent peut effectuer plusieurs prêts : **1:N**.
- Un ouvrage peut apparaître dans plusieurs prêts : **1:N**.
- Un ouvrage peut appartenir à plusieurs catégories et une catégorie peut contenir plusieurs ouvrages : **N:N**.
- La relation N:N est gérée par la table pivot `ouvrage_categorie`.

Le schéma ERD est disponible dans [`docs/erd.png`](docs/erd.png).

## Structure du projet

```text
BiblioTech/
├── docs/
│   └── erd.png
├── sql/
│   ├── schema.sql
│   ├── seed.sql
│   └── queries.sql
├── .gitignore
├── compose.yaml
├── setup.sh
└── README.md
```

## Prérequis

Avant de commencer, installer :

- Docker Desktop
- Docker Compose (inclus dans Docker Desktop)
- Git

## Installation et configuration

### Prérequis

Avant de commencer, assurez-vous d'avoir installé :

- Git
- Docker Desktop
- Docker Compose

### 1. Cloner le dépôt

```bash
git clone <URL_DU_DEPOT>
cd BiblioTech
```

### 2. Configurer les variables d'environnement

Créez un fichier `.env` à la racine du projet avec les variables suivantes :

```env
POSTGRES_DB=nom_de_votre_base
POSTGRES_USER=votre_utilisateur
POSTGRES_PASSWORD=votre_mot_de_passe
```

Remplacez les valeurs d'exemple par vos propres identifiants.

**Important :** Le fichier `.env` est exclu du suivi Git grâce au fichier `.gitignore`. Ne partagez jamais vos identifiants de connexion et ne les ajoutez pas au dépôt.

### 3. Construire et démarrer PostgreSQL

Exécutez la commande suivante :

```bash
docker compose up --build -d
```

Cette commande permet de construire l'image Docker personnalisée à partir du `Dockerfile`, puis de démarrer le conteneur PostgreSQL en arrière-plan.

### 4. Vérifier le conteneur

Pour vérifier que le conteneur fonctionne correctement :

```bash
docker compose ps
```

Pour consulter les journaux du service PostgreSQL :

```bash
docker compose logs -f db
```

### 5. Se connecter à PostgreSQL

Pour accéder directement au terminal PostgreSQL depuis le conteneur :

```bash
docker compose exec db sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"'
```

### 6. Exécuter les scripts SQL

**Créer la structure de la base de données :**

```bash
docker compose exec -T db sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"' < sql/schema.sql
```

**Insérer les données initiales :**

```bash
docker compose exec -T db sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"' < sql/seed.sql
```

**Exécuter les requêtes SQL :**

```bash
docker compose exec -T db sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"' < sql/queries.sql
```

### 7. Arrêter les conteneurs

Pour arrêter les conteneurs sans supprimer les données persistantes :

```bash
docker compose down
```

Pour arrêter les conteneurs et supprimer également le volume contenant les données PostgreSQL :

```bash
docker compose down -v
```

**Attention :** L'option `-v` supprime définitivement les données stockées dans le volume PostgreSQL. Cette opération ne doit être effectuée que si vous souhaitez réinitialiser complètement la base de données.## Connexion à PostgreSQL

Pour ouvrir une session interactive :

```bash
docker compose exec db sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"'
```

Quelques commandes PostgreSQL utiles :

```sql
-- Afficher les tables
\dt

-- Afficher la structure d'une table
\d adherent

-- Afficher les données
SELECT * FROM adherent;

-- Quitter PostgreSQL
\q
```

## Contraintes et intégrité des données

La base utilise notamment :

- `PRIMARY KEY` pour identifier chaque enregistrement.
- `FOREIGN KEY` pour garantir les relations entre les tables.
- `NOT NULL` pour les champs obligatoires.
- `UNIQUE` pour éviter les doublons d'emails et d'ISBN.
- `DEFAULT` pour définir des valeurs par défaut.
- `CHECK` pour contrôler les statuts, les quantités et la cohérence des dates.
- `ON DELETE RESTRICT` pour protéger l'historique des prêts.
- `ON DELETE CASCADE` pour supprimer les associations de la table pivot lorsqu'un ouvrage ou une catégorie est supprimé.

## Requêtes SQL

Le fichier [`sql/queries.sql`](sql/queries.sql) regroupe les requêtes permettant d'exploiter les données de la médiathèque, notamment :

- Recherche et filtrage avec `WHERE`.
- Tri avec `ORDER BY` et limitation avec `LIMIT`.
- Jointures avec `INNER JOIN` et `LEFT JOIN`.
- Statistiques avec `COUNT`, `SUM` et `AVG`.
- Regroupement avec `GROUP BY` et filtrage avec `HAVING`.

## Tests

Les vérifications manuelles sont consignées dans [`tests/manual-tests.md`](tests/manual-tests.md).

Elles couvrent notamment :
- La création des tables.
- L'insertion des données.
- Les relations entre les tables.
- Les contraintes d'intégrité.
- Les requêtes de consultation et les statistiques.

## Objectifs pédagogiques

Ce projet permet de mettre en pratique :

- L'analyse d'un besoin métier.
- La modélisation relationnelle et les cardinalités.
- La création et l'alimentation d'une base SQL.
- Les clés primaires, étrangères et contraintes.
- Les jointures et fonctions d'agrégation.
- L'utilisation de Docker pour un environnement de développement reproductible.
- Le versionnement du travail avec Git.

## Auteur

Projet individuel réalisé dans le cadre de la formation YouCode.

**Projet :** Modélisation relationnelle (ERD) et implémentation d'une base de données SQL.
