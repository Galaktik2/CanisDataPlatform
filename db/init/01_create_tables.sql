DROP TABLE IF EXISTS Chiens; 
DROP TABLE IF EXISTS clients; 
DROP TABLE IF EXISTS Races;

--Table Races
CREATE TABLE Races (
    IdRace SERIAL PRIMARY KEY,
    NomRace VARCHAR(45) NOT NULL
);

--Table Clients
CREATE TABLE Clients (
    IdClient SERIAL PRIMARY KEY,
    NomClient VARCHAR(45) NOT NULL,
    PrenomClient VARCHAR(45) NOT NULL,
    AdresseClient VARCHAR(45) NOT NULL,
    CpClient VARCHAR(10) NOT NULL,
    VilleClient VARCHAR(60) NOT NULL,
    PaysClient VARCHAR(45) NOT NULL,
    TelClient VARCHAR(45) DEFAULT NULL,
    EmailClient VARCHAR(45) DEFAULT NULL
);

--Table Chiens
CREATE TABLE Chiens (
    IdChien SERIAL PRIMARY KEY,
    NomChien VARCHAR(45) NOT NULL,
    SexeChien BOOLEAN DEFAULT NULL,
    NumTatouageChien VARCHAR(45) DEFAULT NULL,
    DateNaissanceChien DATE DEFAULT NULL,
    CouleurPelageChien VARCHAR(45) DEFAULT NULL,
    IdRace INT DEFAULT NULL,
    IdClient INT DEFAULT NULL,
    PrixVente DECIMAL DEFAULT NULL,
    DateVente DATE DEFAULT NULL
);