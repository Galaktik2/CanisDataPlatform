-- Nettoyage avant de rejouer le script
DELETE FROM Chiens WHERE NomChien IN ('Ciboulette', 'Paf');

-- =====================
-- PRATIQUE INSERT UPDATE DELETE
-- =====================

-- Situation : Nathalie reçoit un nouveau chiot femelle Chihuahua
-- Elle l'appelle Ciboulette, née le 2024-02-01

-- 1. Insertion de Ciboulette
INSERT INTO Chiens (NomChien, IdRace, SexeChien, DateNaissanceChien)
VALUES ('Ciboulette', 3, false, '2024-02-01');

-- Vérification
SELECT IdChien, NomChien, IdRace, SexeChien, DateNaissanceChien FROM Chiens WHERE NomChien = 'Ciboulette';

-- 2. Le vétérinaire annonce que Ciboulette est un mâle
-- Nathalie le renomme Paf et ajoute le numéro de tatouage
UPDATE Chiens 
SET NomChien = 'Paf', SexeChien = true, NumTatouageChien = '256819'
WHERE IdChien = (SELECT MAX(IdChien) FROM Chiens WHERE NomChien = 'Ciboulette' OR NomChien = 'Paf');

-- Vérification
SELECT IdChien, NomChien, IdRace, SexeChien, NumTatouageChien FROM Chiens WHERE NomChien = 'Paf';

-- 3. Paf s'enfuit, ses maîtres viennent le chercher
-- Nathalie le supprime de la base
DELETE FROM Chiens WHERE NomChien = 'Paf';

-- Vérification
SELECT COUNT(*) FROM Chiens;

-- 4. Nathalie accueille Terminator, un chiot errant
-- Mâle, né le 03/03/2024, race inconnue
INSERT INTO Chiens (NomChien, SexeChien, DateNaissanceChien)
VALUES ('Terminator', true, '2024-03-03');

-- Vérification
SELECT IdChien, NomChien, SexeChien, DateNaissanceChien, IdRace FROM Chiens WHERE NomChien = 'Terminator';