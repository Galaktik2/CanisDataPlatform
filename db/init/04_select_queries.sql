-- =================================================
-- REQUÊTES D'EXPLORATION - Élevage ChiensPourTous
-- =================================================

-- -------------------------------------------------
-- 1. GESTION DU STOCK
-- -------------------------------------------------

-- Chiens disponibles à l'adoption
SELECT IdChien, NomChien, CouleurPelageChien, DateNaissanceChien
FROM Chiens 
WHERE IdClient IS NULL;

-- Chiens déjà adoptés
SELECT IdChien, NomChien, DateVente
FROM Chiens 
WHERE IdClient IS NOT NULL;

-- Nombre total de chiens disponibles
SELECT COUNT(*) AS ChiensDisponibles
FROM Chiens 
WHERE IdClient IS NULL;

-- -------------------------------------------------
-- 2. RECHERCHE D'UN CHIEN
-- -------------------------------------------------

-- Recherche par race
SELECT c.IdChien, c.NomChien, r.NomRace, c.SexeChien, c.CouleurPelageChien
FROM Chiens c
JOIN Races r ON c.IdRace = r.IdRace
WHERE r.NomRace = 'Labrador' AND c.IdClient IS NULL;

-- Recherche par sexe (true = mâle, false = femelle)
SELECT IdChien, NomChien, SexeChien
FROM Chiens
WHERE SexeChien = true AND IdClient IS NULL;

-- Recherche par couleur de pelage
SELECT IdChien, NomChien, CouleurPelageChien
FROM Chiens
WHERE CouleurPelageChien ILIKE '%noir%' AND IdClient IS NULL;

-- Recherche par fourchette de prix
SELECT IdChien, NomChien, PrixVente
FROM Chiens
WHERE PrixVente BETWEEN 400 AND 800
AND IdClient IS NULL;

-- Recherche par nom (insensible à la casse)
SELECT IdChien, NomChien, DateNaissanceChien
FROM Chiens
WHERE NomChien ILIKE 'buddy';

-- -------------------------------------------------
-- 3. GESTION DES CLIENTS
-- -------------------------------------------------

-- Liste complète des clients
SELECT IdClient, NomClient, PrenomClient, VilleClient, TelClient, EmailClient
FROM Clients
ORDER BY NomClient, PrenomClient;

-- Clients par ville
SELECT NomClient, PrenomClient, VilleClient
FROM Clients
WHERE VilleClient IN ('Lyon', 'Paris', 'Nice')
ORDER BY VilleClient, NomClient;

-- Clients avec adresse Gmail
SELECT NomClient, PrenomClient, EmailClient
FROM Clients
WHERE EmailClient ~ '@gmail';

-- Historique des adoptions d'un client
SELECT c.NomChien, c.PrixVente, c.DateVente
FROM Chiens c
JOIN Clients cl ON c.IdClient = cl.IdClient
WHERE cl.NomClient = 'Johnson' AND cl.PrenomClient = 'Céline'
ORDER BY c.DateVente;

-- -------------------------------------------------
-- 4. ANALYSE DES ADOPTIONS
-- -------------------------------------------------

-- Chiffre d'affaires total
SELECT SUM(PrixVente) AS CA_Total
FROM Chiens
WHERE DateVente IS NOT NULL;

-- Chiffre d'affaires par année
SELECT date_part('year', DateVente) AS Annee, SUM(PrixVente) AS CA
FROM Chiens
WHERE DateVente IS NOT NULL
GROUP BY Annee
ORDER BY Annee;

-- Les 5 chiens les plus chers adoptés
SELECT NomChien, PrixVente, DateVente
FROM Chiens
WHERE PrixVente IS NOT NULL
ORDER BY PrixVente DESC
LIMIT 5;

-- Adoptions par année
SELECT date_part('year', DateVente) AS Annee, COUNT(*) AS NbAdoptions
FROM Chiens
WHERE DateVente IS NOT NULL
GROUP BY Annee
ORDER BY Annee;

-- -------------------------------------------------
-- 5. STATISTIQUES DE L'ÉLEVAGE
-- -------------------------------------------------

-- Nombre total de chiens
SELECT COUNT(*) AS NbChiens FROM Chiens;

-- Nombre de chiens par race
SELECT r.NomRace, COUNT(*) AS NbChiens
FROM Chiens c
JOIN Races r ON c.IdRace = r.IdRace
GROUP BY r.NomRace
ORDER BY NbChiens DESC;

-- Noms distincts des chiens
SELECT DISTINCT NomChien FROM Chiens ORDER BY NomChien;

-- Chiens nés avant 2018
SELECT NomChien, DateNaissanceChien
FROM Chiens
WHERE DateNaissanceChien < '2018-01-01'
ORDER BY DateNaissanceChien;