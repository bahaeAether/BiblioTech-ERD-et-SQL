-- ============================================
-- 1. AFFICHER TOUS LES ADHERENTS ACTIFS
-- ============================================

SELECT * FROM adherent WHERE statut = 'actif';

-- ============================================
-- 2. AFFICHER LES OUVRAGES PAR ANNEE
-- ============================================

SELECT titre, auteur, annee_publication
FROM ouvrage
ORDER BY annee_publication DESC
LIMIT 10;

-- ============================================
-- 3. RECHERCHER LES ADHERENTS PAR NOM
-- ============================================

SELECT * FROM adherent WHERE nom ILIKE '%ala%';

-- ============================================
-- 4. AFFICHER LES PRETS AVEC LES ADHERENTS
-- ============================================

SELECT pret.id AS pret_id, adherent.nom, adherent.prenom, pret.date_sortie, pret.date_retour_prevue, pret.date_retour_reelle
FROM pret
    INNER JOIN adherent ON pret.adherent_id = adherent.id
ORDER BY pret.date_sortie DESC;

-- ============================================
-- 5. AFFICHER LES PRETS AVEC LES OUVRAGES
-- ============================================

SELECT pret.id AS pret_id, adherent.nom, adherent.prenom, ouvrage.titre, ouvrage.auteur, pret.date_sortie, pret.date_retour_prevue
FROM pret
    INNER JOIN adherent ON pret.adherent_id = adherent.id
    INNER JOIN ouvrage ON pret.ouvrage_id = ouvrage.id
ORDER BY pret.date_sortie DESC;

-- ============================================
-- 6. AFFICHER LES OUVRAGES ET LEURS CATEGORIES
-- ============================================

SELECT ouvrage.titre, categorie.libelle AS categorie
FROM
    ouvrage
    INNER JOIN ouvrage_categorie ON ouvrage.id = ouvrage_categorie.ouvrage_id
    INNER JOIN categorie ON ouvrage_categorie.categorie_id = categorie.id
ORDER BY ouvrage.titre;

-- ============================================
-- 7. AFFICHER TOUS LES OUVRAGES ET LEURS PRETS
-- ============================================

SELECT ouvrage.titre, pret.id AS pret_id, pret.date_sortie, pret.date_retour_reelle
FROM ouvrage
    LEFT JOIN pret ON ouvrage.id = pret.ouvrage_id
ORDER BY ouvrage.titre;

-- ============================================
-- 8. COMPTER LES PRETS DE CHAQUE ADHERENT
-- ============================================

SELECT adherent.id, adherent.nom, adherent.prenom, COUNT(pret.id) AS nombre_prets
FROM adherent
    LEFT JOIN pret ON adherent.id = pret.adherent_id
GROUP BY
    adherent.id,
    adherent.nom,
    adherent.prenom
ORDER BY nombre_prets DESC;

-- ============================================
-- 9. TROUVER LES OUVRAGES LES PLUS EMPRUNTES
-- ============================================

SELECT ouvrage.titre, COUNT(pret.id) AS nombre_prets
FROM ouvrage
    INNER JOIN pret ON ouvrage.id = pret.ouvrage_id
GROUP BY
    ouvrage.id,
    ouvrage.titre
HAVING
    COUNT(pret.id) >= 2
ORDER BY nombre_prets DESC;

-- ============================================
-- 10. CALCULER LE NOMBRE TOTAL D'EXEMPLAIRES
-- ============================================

SELECT SUM(nombre_exemplaires) AS total_exemplaires FROM ouvrage;

-- ============================================
-- 11. CALCULER LA MOYENNE DES EXEMPLAIRES
-- ============================================

SELECT AVG(nombre_exemplaires) AS moyenne_exemplaires FROM ouvrage;

-- ============================================
-- 12. CALCULER LES STATISTIQUES PAR CATEGORIE
-- COUNT : nombre d'ouvrages par categorie.
-- SUM   : total des exemplaires par categorie.
-- AVG   : moyenne des exemplaires par ouvrage.
-- GROUP BY : regroupe par categorie.
-- HAVING : affiche les categories contenant
-- au moins deux ouvrages.
-- ============================================

SELECT
    categorie.libelle,
    COUNT(ouvrage.id) AS nombre_ouvrages,
    SUM(ouvrage.nombre_exemplaires) AS total_exemplaires,
    ROUND(
        AVG(ouvrage.nombre_exemplaires),
        2
    ) AS moyenne_exemplaires
FROM
    categorie
    INNER JOIN ouvrage_categorie ON categorie.id = ouvrage_categorie.categorie_id
    INNER JOIN ouvrage ON ouvrage_categorie.ouvrage_id = ouvrage.id
GROUP BY
    categorie.id,
    categorie.libelle
HAVING
    COUNT(ouvrage.id) >= 2
ORDER BY nombre_ouvrages DESC;

-- ============================================
-- 13. AFFICHER LES PRETS EN RETARD
-- ============================================

SELECT adherent.nom, adherent.prenom, ouvrage.titre, pret.date_retour_prevue
FROM pret
    INNER JOIN adherent ON pret.adherent_id = adherent.id
    INNER JOIN ouvrage ON pret.ouvrage_id = ouvrage.id
WHERE
    pret.date_retour_reelle IS NULL
    AND pret.date_retour_prevue < CURRENT_DATE
ORDER BY pret.date_retour_prevue;

-- ============================================
-- 14. AFFICHER LES OUVRAGES JAMAIS EMPRUNTES
-- ============================================

SELECT ouvrage.id, ouvrage.titre, ouvrage.auteur
FROM ouvrage
WHERE
    NOT EXISTS (
        SELECT 1
        FROM pret
        WHERE
            pret.ouvrage_id = ouvrage.id
    );
