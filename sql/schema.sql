CREATE TABLE IF NOT EXISTS adherent (
    id serial PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    telephone VARCHAR(20),
    date_inscription DATE DEFAULT CURRENT_DATE,
    statut VARCHAR(20) NOT NULL DEFAULT 'actif' CHECK (
        statut IN ('actif', 'suspendu')
    )
);

CREATE TABLE IF NOT EXISTS ouvrage (
    id INTEGER generated always AS identity PRIMARY KEY,
    titre VARCHAR(255) NOT NULL,
    auteur VARCHAR(150) NOT NULL,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    annee_publication SMALLINT,
    nombre_exemplaires INTEGER NOT NULL DEFAULT 1 CHECK (nombre_exemplaires >= 0)
);

CREATE TABLE IF NOT EXISTS categorie (
    id INTEGER generated always AS identity PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE IF NOT EXISTS pret (
    id INTEGER generated always AS identity PRIMARY KEY,
    adherent_id INTEGER NOT NULL,
    ouvrage_id INTEGER NOT NULL,
    date_sortie DATE NOT NULL,
    date_retour_prevue DATE NOT NULL CHECK (
        date_retour_prevue >= date_sortie
    ),
    date_retour_reelle DATE CHECK (
        date_retour_reelle IS NULL
        OR date_retour_reelle >= date_sortie
    ),
    FOREIGN KEY (adherent_id) REFERENCES adherent (id) ON DELETE RESTRICT,
    FOREIGN KEY (ouvrage_id) REFERENCES ouvrage (id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS ouvrage_categorie (
    ouvrage_id INTEGER NOT NULL,
    categorie_id INTEGER NOT NULL,
    Foreign Key (ouvrage_id) REFERENCES ouvrage (id) ON DELETE CASCADE,
    Foreign Key (categorie_id) REFERENCES categorie (id) ON DELETE CASCADE,
    PRIMARY KEY (ouvrage_id, categorie_id)
);
