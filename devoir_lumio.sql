-- ==========================================
-- 1. CRÉATION DES TABLES ET INSERTION
-- ==========================================
CREATE TABLE clients (id INTEGER, nom VARCHAR, zone VARCHAR, email VARCHAR);
INSERT INTO clients VALUES
  (1, 'Inès',  'Nord',   'ines@example.com'),
  (2, 'Malik', 'Sud',    NULL),
  (3, 'Sara',  'Centre', 'sara@example.com'),
  (4, 'Noé',   'Nord',   NULL),
  (5, 'Lina',  'Sud',    'lina@example.com');

CREATE TABLE commandes (id INTEGER, client_id INTEGER, produit VARCHAR, categorie VARCHAR, montant INTEGER, semaine INTEGER);
INSERT INTO commandes VALUES
  (1,  1, 'riz',     'épicerie', 3600, 1),
  (2,  1, 'savon',   'hygiène',   800, 1),
  (3,  2, 'huile',   'épicerie', 5000, 1),
  (4,  3, 'lait',    'frais',    1500, 2),
  (5,  2, 'riz',     'épicerie', 6000, 2),
  (6,  4, 'tomates', 'frais',    2400, 2),
  (7,  1, 'huile',   'épicerie', 2500, 3),
  (8,  3, 'savon',   'hygiène',  1600, 3),
  (9,  4, 'sucre',   'épicerie', 5400, 3),
  (10, 2, 'lait',    'frais',    3000, 4),
  (11, 3, 'riz',     'épicerie', 7200, 4),
  (12, 1, 'tomates', 'frais',    1200, 4);

-- ==========================================
-- REQUÊTE 1 : SELECT filtré avec WHERE + ORDER BY
-- Objectif : Afficher les commandes d'épicerie de la plus chère à la moins chère
-- ==========================================
SELECT produit, montant, semaine
FROM commandes
WHERE categorie = 'épicerie'
ORDER BY montant DESC;

-- ==========================================
-- REQUÊTE 2 : JOIN entre deux tables
-- Objectif : Associer le nom et la zone du client à chaque commande
-- ==========================================
SELECT c.nom, c.zone, cmd.produit, cmd.montant
FROM commandes cmd
JOIN clients c ON cmd.client_id = c.id;

-- ==========================================
-- REQUÊTE 3 : GROUP BY avec agrégations (SUM, AVG) et HAVING
-- Objectif : Calculer le total et la moyenne par catégorie (> 5000 au total)
-- ==========================================
SELECT 
    categorie, 
    SUM(montant) AS total_ventes, 
    ROUND(AVG(montant), 2) AS panier_moyen
FROM commandes
GROUP BY categorie
HAVING SUM(montant) > 5000;

-- ==========================================
-- REQUÊTE 4 : CTE (WITH) à 2 étapes
-- Objectif : Identifier les clients ayant dépensé plus de 10 000 au total
-- ==========================================
WITH total_par_client AS (
    SELECT client_id, SUM(montant) AS total_depense
    FROM commandes
    GROUP BY client_id
),
meilleurs_clients AS (
    SELECT client_id, total_depense
    FROM total_par_client
    WHERE total_depense > 10000
)
SELECT c.nom, mc.total_depense
FROM meilleurs_clients mc
JOIN clients c ON mc.client_id = c.id;

-- ==========================================
-- REQUÊTE 5 : WINDOW FUNCTION (RANK)
-- Objectif : Classer les produits les plus chers au sein de chaque catégorie
-- ==========================================
SELECT 
    categorie,
    produit,
    montant,
    RANK() OVER (PARTITION BY categorie ORDER BY montant DESC) AS rang_prix
FROM commandes;
