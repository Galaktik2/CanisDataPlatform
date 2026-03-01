-- =================================================
-- JOINTURES ET AGRÉGATIONS - Élevage ChiensPourTous
-- =================================================

-- -------------------------------------------------
-- JOINTURES - Vue complète de l'élevage
-- -------------------------------------------------

-- Tous les chiens adoptés avec leur propriétaire et leur race
SELECT CONCAT(cl.PrenomClient, ' ', cl.NomClient) AS Client,
       ch.NomChien AS Chien,
       r.NomRace AS Race
FROM Clients cl
INNER JOIN Chiens ch ON ch.IdClient = cl.IdClient
INNER JOIN Races r ON ch.IdRace = r.IdRace;

-- Tous les chiens (adoptés ou non) avec leur propriétaire si existant
SELECT ch.NomChien AS Chien,
       ch.CouleurPelageChien AS Couleur,
       CONCAT(cl.PrenomClient, ' ', cl.NomClient) AS Proprietaire
FROM Clients cl
RIGHT JOIN Chiens ch ON ch.IdClient = cl.IdClient;

-- Tous les clients (prospects inclus) avec leur chien si existant
SELECT CONCAT(cl.PrenomClient, ' ', cl.NomClient) AS Client,
       cl.VilleClient AS Ville,
       ch.NomChien AS Chien,
       r.NomRace AS Race
FROM Clients cl
LEFT OUTER JOIN Chiens ch ON ch.IdClient = cl.IdClient
LEFT OUTER JOIN Races r ON ch.IdRace = r.IdRace;

-- -------------------------------------------------
-- STATISTIQUES GÉNÉRALES
-- -------------------------------------------------

-- Nombre total de chiens dans l'élevage
SELECT COUNT(*) AS "Total chiens" FROM Chiens;

-- Nombre de chiens tatoués
SELECT COUNT(NumTatouageChien) AS "Chiens tatoués" FROM Chiens;

-- Répartition mâles et femelles
SELECT 
    CASE WHEN SexeChien = true THEN 'Mâle' ELSE 'Femelle' END AS Sexe,
    COUNT(*) AS "Nombre de chiens"
FROM Chiens
GROUP BY SexeChien;

-- Nombre de chiens par race
SELECT r.NomRace AS Race, COUNT(*) AS "Nombre de chiens"
FROM Chiens ch
INNER JOIN Races r ON ch.IdRace = r.IdRace
GROUP BY r.NomRace
ORDER BY COUNT(*) DESC;

-- -------------------------------------------------
-- ANALYSE FINANCIÈRE
-- -------------------------------------------------

-- Chiffre d'affaires total
SELECT SUM(PrixVente) AS "CA Total" FROM Chiens WHERE DateVente IS NOT NULL;

-- Chiffre d'affaires par année (arrondi par excès)
SELECT date_part('year', DateVente) AS Annee,
       CEIL(SUM(PrixVente)) AS CA,
       COUNT(*) AS "Nb adoptions"
FROM Chiens
WHERE DateVente IS NOT NULL
GROUP BY Annee
ORDER BY CA DESC;

-- Prix moyen, minimum et maximum des adoptions
SELECT 
    ROUND(AVG(PrixVente), 2) AS "Prix moyen",
    MIN(PrixVente) AS "Prix minimum",
    MAX(PrixVente) AS "Prix maximum"
FROM Chiens
WHERE PrixVente IS NOT NULL;

-- Les 5 adoptions les plus chères
SELECT ch.NomChien AS Chien,
       r.NomRace AS Race,
       CONCAT(cl.PrenomClient, ' ', cl.NomClient) AS Adoptant,
       ch.PrixVente AS Prix,
       ch.DateVente AS "Date adoption"
FROM Chiens ch
INNER JOIN Races r ON ch.IdRace = r.IdRace
INNER JOIN Clients cl ON ch.IdClient = cl.IdClient
ORDER BY ch.PrixVente DESC
LIMIT 5;

-- Simulation CA 2023 avec prix doublés
SELECT SUM(PrixVente * 2) AS "CA simulé (prix x2)"
FROM Chiens
WHERE date_part('year', DateVente) = 2023;

-- -------------------------------------------------
-- FIDÉLITÉ CLIENTS
-- -------------------------------------------------

-- Nombre d'adoptions par client
SELECT CONCAT(cl.PrenomClient, ' ', cl.NomClient) AS Client,
       COUNT(*) AS "Chiens adoptés"
FROM Chiens ch
INNER JOIN Clients cl ON ch.IdClient = cl.IdClient
GROUP BY cl.IdClient, cl.PrenomClient, cl.NomClient
ORDER BY COUNT(*) DESC;

-- Clients ayant adopté plus d'un chien
SELECT CONCAT(cl.PrenomClient, ' ', cl.NomClient) AS Client,
       COUNT(*) AS "Chiens adoptés"
FROM Chiens ch
INNER JOIN Clients cl ON ch.IdClient = cl.IdClient
GROUP BY cl.IdClient, cl.PrenomClient, cl.NomClient
HAVING COUNT(*) > 1
ORDER BY COUNT(*) DESC;