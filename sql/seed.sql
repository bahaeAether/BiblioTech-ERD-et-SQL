-- ============================================
-- 1. ADHERENTS
-- ============================================

INSERT INTO
    adherent (
        nom,
        prenom,
        email,
        telephone,
        date_inscription,
        statut
    )
VALUES (
        'Alami',
        'Ahmed',
        'ahmed.alami@email.com',
        '0612345678',
        '2025-01-10',
        'actif'
    ),
    (
        'Bennani',
        'Sara',
        'sara.bennani@email.com',
        '0623456789',
        '2025-02-15',
        'actif'
    ),
    (
        'Idrissi',
        'Youssef',
        'youssef.idrissi@email.com',
        '0634567890',
        '2025-03-20',
        'actif'
    ),
    (
        'Tazi',
        'Fatima',
        'fatima.tazi@email.com',
        '0645678901',
        '2025-04-05',
        'suspendu'
    ),
    (
        'Amrani',
        'Omar',
        'omar.amrani@email.com',
        '0656789012',
        '2025-05-12',
        'actif'
    ),
    (
        'Fassi',
        'Salma',
        'salma.fassi@email.com',
        '0667890123',
        '2025-06-18',
        'actif'
    ),
    (
        'Karimi',
        'Mehdi',
        'mehdi.karimi@email.com',
        '0678901234',
        '2025-07-22',
        'actif'
    ),
    (
        'Mansouri',
        'Nadia',
        'nadia.mansouri@email.com',
        '0689012345',
        '2025-08-30',
        'suspendu'
    ),
    (
        'Chraibi',
        'Hamza',
        'hamza.chraibi@email.com',
        '0690123456',
        '2025-09-14',
        'actif'
    ),
    (
        'Saidi',
        'Lina',
        'lina.saidi@email.com',
        '0601234567',
        '2025-10-25',
        'actif'
    );

-- ============================================
-- 2. CATEGORIES
-- ============================================

INSERT INTO
    categorie (libelle, description)
VALUES (
        'Roman',
        'Romans litteraires et fictions'
    ),
    (
        'Science-fiction',
        'Ouvrages de science-fiction et anticipation'
    ),
    (
        'Informatique',
        'Programmation, reseaux et technologies'
    ),
    (
        'Histoire',
        'Livres historiques et biographies'
    ),
    (
        'Developpement personnel',
        'Psychologie et developpement personnel'
    );

-- ============================================
-- 3. OUVRAGES
-- ============================================

INSERT INTO
    ouvrage (
        titre,
        auteur,
        isbn,
        annee_publication,
        nombre_exemplaires
    )
VALUES (
        'Les Miserables',
        'Victor Hugo',
        '9782070409228',
        1862,
        5
    ),
    (
        'L Etranger',
        'Albert Camus',
        '9782070360024',
        1942,
        4
    ),
    (
        'Le Petit Prince',
        'Antoine de Saint-Exupery',
        '9782070612758',
        1943,
        8
    ),
    (
        '1984',
        'George Orwell',
        '9780451524935',
        1949,
        6
    ),
    (
        'Dune',
        'Frank Herbert',
        '9780441172719',
        1965,
        3
    ),
    (
        'Fondation',
        'Isaac Asimov',
        '9780553293357',
        1951,
        4
    ),
    (
        'Clean Code',
        'Robert C. Martin',
        '9780132350884',
        2008,
        3
    ),
    (
        'The Pragmatic Programmer',
        'David Thomas',
        '9780135957059',
        2019,
        2
    ),
    (
        'Introduction to Algorithms',
        'Thomas H. Cormen',
        '9780262046305',
        2022,
        2
    ),
    (
        'JavaScript: The Good Parts',
        'Douglas Crockford',
        '9780596517748',
        2008,
        4
    ),
    (
        'Sapiens',
        'Yuval Noah Harari',
        '9780062316097',
        2011,
        5
    ),
    (
        'Une breve histoire du temps',
        'Stephen Hawking',
        '9780553380163',
        1988,
        3
    ),
    (
        'Le monde de Sophie',
        'Jostein Gaarder',
        '9782070380061',
        1991,
        4
    ),
    (
        'L Art de la guerre',
        'Sun Tzu',
        '9781590302255',
        -500,
        3
    ),
    (
        'Atomic Habits',
        'James Clear',
        '9780735211292',
        2018,
        5
    ),
    (
        'Deep Work',
        'Cal Newport',
        '9781455586691',
        2016,
        3
    ),
    (
        'Thinking Fast and Slow',
        'Daniel Kahneman',
        '9780374533557',
        2011,
        2
    ),
    (
        'Harry Potter a l ecole des sorciers',
        'J.K. Rowling',
        '9780747532699',
        1997,
        7
    ),
    (
        'The Hobbit',
        'J.R.R. Tolkien',
        '9780547928227',
        1937,
        4
    ),
    (
        'L histoire du Maroc',
        'Abdallah Laroui',
        '9789981897000',
        1977,
        3
    );

-- ============================================
-- 4. ASSOCIATION OUVRAGE - CATEGORIE
-- Table pivot : ouvrage_categorie
-- ============================================

INSERT INTO ouvrage_categorie (ouvrage_id, categorie_id)

SELECT o.id, c.id
FROM (
        VALUES ('Les Miserables', 'Roman'),
            ('L Etranger', 'Roman'),
            ('Le Petit Prince', 'Roman'),
            ('1984', 'Roman'),
            ('1984', 'Science-fiction'),
            ('Dune', 'Science-fiction'),
            (
                'Fondation',
                'Science-fiction'
            ),
            ('Clean Code', 'Informatique'),
            (
                'The Pragmatic Programmer',
                'Informatique'
            ),
            (
                'Introduction to Algorithms',
                'Informatique'
            ),
            (
                'JavaScript: The Good Parts',
                'Informatique'
            ),
            ('Sapiens', 'Histoire'),
            (
                'Une breve histoire du temps',
                'Histoire'
            ),
            ('Le monde de Sophie', 'Roman'),
            (
                'L Art de la guerre',
                'Histoire'
            ),
            (
                'Atomic Habits',
                'Developpement personnel'
            ),
            (
                'Deep Work',
                'Developpement personnel'
            ),
            (
                'Thinking Fast and Slow',
                'Developpement personnel'
            ),
            (
                'Harry Potter a l ecole des sorciers',
                'Roman'
            ),
            ('The Hobbit', 'Roman'),
            (
                'L histoire du Maroc',
                'Histoire'
            )
    ) AS associations (titre, libelle)
    JOIN ouvrage o ON o.titre = associations.titre
    JOIN categorie c ON c.libelle = associations.libelle;

-- ============================================
-- 5. PRETS
-- ============================================

INSERT INTO
    pret (
        adherent_id,
        ouvrage_id,
        date_sortie,
        date_retour_prevue,
        date_retour_reelle
    )
VALUES

-- Prets retournes
(
    (
        SELECT id
        FROM adherent
        WHERE
            email = 'ahmed.alami@email.com'
    ),
    (
        SELECT id
        FROM ouvrage
        WHERE
            isbn = '9782070409228'
    ),
    '2026-11-01',
    '2026-11-15',
    '2026-11-12'
),
(
    (
        SELECT id
        FROM adherent
        WHERE
            email = 'sara.bennani@email.com'
    ),
    (
        SELECT id
        FROM ouvrage
        WHERE
            isbn = '9782070360024'
    ),
    '2026-11-03',
    '2026-11-17',
    '2026-11-16'
),
(
    (
        SELECT id
        FROM adherent
        WHERE
            email = 'youssef.idrissi@email.com'
    ),
    (
        SELECT id
        FROM ouvrage
        WHERE
            isbn = '9780132350884'
    ),
    '2026-11-05',
    '2026-11-19',
    '2026-11-18'
),
(
    (
        SELECT id
        FROM adherent
        WHERE
            email = 'omar.amrani@email.com'
    ),
    (
        SELECT id
        FROM ouvrage
        WHERE
            isbn = '9780062316097'
    ),
    '2026-11-07',
    '2026-11-21',
    '2026-11-20'
),
(
    (
        SELECT id
        FROM adherent
        WHERE
            email = 'salma.fassi@email.com'
    ),
    (
        SELECT id
        FROM ouvrage
        WHERE
            isbn = '9780451524935'
    ),
    '2026-11-10',
    '2026-11-24',
    '2026-11-22'
),

-- Prets en retard (non retournes)
(
    (
        SELECT id
        FROM adherent
        WHERE
            email = 'mehdi.karimi@email.com'
    ),
    (
        SELECT id
        FROM ouvrage
        WHERE
            isbn = '9780441172719'
    ),
    '2026-11-01',
    '2026-11-15',
    NULL
),
(
    (
        SELECT id
        FROM adherent
        WHERE
            email = 'nadia.mansouri@email.com'
    ),
    (
        SELECT id
        FROM ouvrage
        WHERE
            isbn = '9780553293357'
    ),
    '2026-11-05',
    '2026-11-19',
    NULL
),
(
    (
        SELECT id
        FROM adherent
        WHERE
            email = 'hamza.chraibi@email.com'
    ),
    (
        SELECT id
        FROM ouvrage
        WHERE
            isbn = '9780135957059'
    ),
    '2026-11-10',
    '2026-11-24',
    NULL
),

-- Prets encore en cours (pas encore en retard)
(
    (
        SELECT id
        FROM adherent
        WHERE
            email = 'lina.saidi@email.com'
    ),
    (
        SELECT id
        FROM ouvrage
        WHERE
            isbn = '9780735211292'
    ),
    '2026-12-15',
    '2026-12-29',
    NULL
),
(
    (
        SELECT id
        FROM adherent
        WHERE
            email = 'ahmed.alami@email.com'
    ),
    (
        SELECT id
        FROM ouvrage
        WHERE
            isbn = '9781590302255'
    ),
    '2026-12-17',
    '2026-12-31',
    NULL
),
(
    (
        SELECT id
        FROM adherent
        WHERE
            email = 'sara.bennani@email.com'
    ),
    (
        SELECT id
        FROM ouvrage
        WHERE
            isbn = '9780747532699'
    ),
    '2026-12-18',
    '2027-01-01',
    NULL
),

-- Autres prets retournes
(
    (
        SELECT id
        FROM adherent
        WHERE
            email = 'fatima.tazi@email.com'
    ),
    (
        SELECT id
        FROM ouvrage
        WHERE
            isbn = '9780547928227'
    ),
    '2026-10-01',
    '2026-10-15',
    '2026-10-14'
),
(
    (
        SELECT id
        FROM adherent
        WHERE
            email = 'omar.amrani@email.com'
    ),
    (
        SELECT id
        FROM ouvrage
        WHERE
            isbn = '9780262046305'
    ),
    '2026-10-10',
    '2026-10-24',
    '2026-10-25'
),

-- Prets en retard supplementaires
(
    (
        SELECT id
        FROM adherent
        WHERE
            email = 'youssef.idrissi@email.com'
    ),
    (
        SELECT id
        FROM ouvrage
        WHERE
            isbn = '9780553380163'
    ),
    '2026-11-15',
    '2026-11-29',
    NULL
),
(
    (
        SELECT id
        FROM adherent
        WHERE
            email = 'salma.fassi@email.com'
    ),
    (
        SELECT id
        FROM ouvrage
        WHERE
            isbn = '9780374533557'
    ),
    '2026-11-20',
    '2026-12-04',
    NULL
);
