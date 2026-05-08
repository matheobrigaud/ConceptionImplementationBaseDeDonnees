-- =========================================================================
-- 0. PURGE DE LA BASE DE DONNÉES (Ordre inversé des dépendances)
-- =========================================================================

DROP TABLE IF EXISTS Livrer;
DROP TABLE IF EXISTS Type_Vehicule;
DROP TABLE IF EXISTS Livraison_Sortante;
DROP TABLE IF EXISTS Provenir;
DROP TABLE IF EXISTS Vehicule;
DROP TABLE IF EXISTS Tournee;
DROP TABLE IF EXISTS Livraison_Entrante;
DROP TABLE IF EXISTS Client;
DROP TABLE IF EXISTS Livreur;
DROP TABLE IF EXISTS Partenaire;
DROP TABLE IF EXISTS CO2;

-- =========================================================================
-- 1. CRÉATION DES TABLES
-- =========================================================================

CREATE TABLE CO2 (
    idCO2 INT AUTO_INCREMENT PRIMARY KEY,
    annee date DEFAULT NULL,
    qteCO2_g_km_ INT NOT NULL
);

CREATE TABLE Partenaire (
    idPartenaire INT AUTO_INCREMENT PRIMARY KEY,
    nomPartenaire VARCHAR(100) NOT NULL,
    ruePartenaire VARCHAR(150),
    cpPartenaire INT,
    villePartenaire VARCHAR(100),
    UNIQUE(nomPartenaire, ruePartenaire, cpPartenaire, villePartenaire)
);

CREATE TABLE Livreur (
    idLivreur INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100),
    dateEmbauche DATE,
    UNIQUE(nom)
);

CREATE TABLE Client (
    idClient INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100),
    rueClient VARCHAR(150),
    cpClient INT,
    villeClient VARCHAR(100),
    UNIQUE(rueClient, cpClient, villeClient)
);

CREATE TABLE Livraison_Entrante (
    idLivraisonE INT AUTO_INCREMENT PRIMARY KEY,
    dateReception DATE,
    nbColis INT,
    idPartenaire INT,
    FOREIGN KEY (idPartenaire) REFERENCES Partenaire(idPartenaire) ON DELETE CASCADE
);

CREATE TABLE Tournee (
    idTournee INT AUTO_INCREMENT PRIMARY KEY,
    dateTournee DATE,
    distanceEstimee_km_ FLOAT,
    idLivreur INT,
    FOREIGN KEY (idLivreur) REFERENCES Livreur(idLivreur) ON DELETE CASCADE
);

CREATE TABLE Vehicule (
    idVehicule INT AUTO_INCREMENT PRIMARY KEY,
    idTournee INT,
    FOREIGN KEY (idTournee) REFERENCES Tournee(idTournee) ON DELETE CASCADE
);

CREATE TABLE Provenir (
    idLivraisonE INT,
    idTournee INT,
    PRIMARY KEY (idLivraisonE, idTournee),
    FOREIGN KEY (idLivraisonE) REFERENCES Livraison_Entrante(idLivraisonE) ON DELETE CASCADE,
    FOREIGN KEY (idTournee) REFERENCES Tournee(idTournee) ON DELETE CASCADE
);

CREATE TABLE Livraison_Sortante (
    idLivraisonS INT AUTO_INCREMENT PRIMARY KEY,
    dateLivraison DATE,
    poids FLOAT,
    idTournee INT,
    FOREIGN KEY (idTournee) REFERENCES Tournee(idTournee) ON DELETE CASCADE
);

CREATE TABLE Type_Vehicule (
    idVehicule INT PRIMARY KEY,
    categorie VARCHAR(100),
    idCO2 INT,
    FOREIGN KEY (idVehicule) REFERENCES Vehicule(idVehicule) ON DELETE CASCADE,
    FOREIGN KEY (idCO2) REFERENCES CO2(idCO2) ON DELETE SET NULL
);

CREATE TABLE Livrer (
    idLivraisonS INT,
    idClient INT,
    PRIMARY KEY (idLivraisonS, idClient),
    FOREIGN KEY (idLivraisonS) REFERENCES Livraison_Sortante(idLivraisonS) ON DELETE CASCADE,
    FOREIGN KEY (idClient) REFERENCES Client(idClient) ON DELETE CASCADE
);

-- =========================================================================
-- 2. INSERTION DU JEU D'ESSAI
-- =========================================================================

-- Table CO2
INSERT INTO CO2 (idCO2, annee, qteCO2_g_km_) VALUES 
(1, '2025-01-01', 4),    
(2, '2025-01-01', 9),    
(3, '2025-01-01', 21), -- <--- LA VIRGULE MANQUANTE ÉTAIT ICI
(4, '2026-01-01', 3),    
(5, '2026-01-01', 7),    
(6, '2026-01-01', 18);  

-- Table Partenaire
INSERT INTO Partenaire (idPartenaire, nomPartenaire, ruePartenaire, cpPartenaire, villePartenaire) VALUES 
(1, 'BioCoop Logistique', '12 Rue de la Terre', 79000, 'Niort'),
(2, 'Fnac Entrepôt', 'Zone Industrielle Nord', 86000, 'Poitiers'),
(3, 'Amazon Hub Sud', '45 Avenue de l Europe', 33000, 'Bordeaux'),
(4, 'Cdiscount Pro', '8 Rue des Artisans', 17000, 'La Rochelle'),
(5, 'Relais Colis Central', 'Avenue de Paris', 79000, 'Niort');

-- Table Livreur
INSERT INTO Livreur (idLivreur, nom, prenom, dateEmbauche) VALUES 
(1, 'Dupont', 'Jean', '2025-06-15'),
(2, 'Martin', 'Sophie', '2025-08-01'),
(3, 'Lefebvre', 'Marc', '2025-09-10'),
(4, 'Garcia', 'Lucas', '2025-11-20'),
(5, 'Boucher', 'Alice', '2026-01-05');

-- Table Client
INSERT INTO Client (idClient, nom, rueClient, cpClient, villeClient) VALUES 
(1, 'Mairie de Niort', 'Place Martin Bastard', 79000, 'Niort'),
(2, 'Hôpital Général', '40 Avenue Charles de Gaulle', 79000, 'Niort'),
(3, 'Entreprise Tech', '12 Rue de la Tech', 33000, 'Bordeaux'),
(4, 'Lycée Jean Macé', '20 Rue Gustave Eiffel', 79000, 'Niort'),
(5, 'Pharmacie Centrale', '5 Place de la Brèche', 79000, 'Niort'),
(6, 'Boutique Mode', '18 Rue Victor Hugo', 86000, 'Poitiers');

-- Table Livraison_Entrante 
INSERT INTO Livraison_Entrante (idLivraisonE, dateReception, nbColis, idPartenaire) VALUES 
(1, '2026-03-01', 120, 1),
(2, '2026-03-02', 85, 2),
(3, '2026-03-02', 200, 3),
(4, '2026-03-03', 45, 1),
(5, '2026-03-04', 310, 4),
(6, '2026-03-05', 150, 5);

-- Table Tournee 
INSERT INTO Tournee (idTournee, dateTournee, distanceEstimee_km_, idLivreur) VALUES 
(1, '2026-03-01', 12.5, 1),
(2, '2026-03-02', 8.0, 2),
(3, '2026-03-02', 15.2, 3),
(4, '2026-03-03', 22.4, 4),
(5, '2026-03-04', 5.6, 5),
(6, '2026-03-05', 18.1, 1),
(7, '2026-03-06', 9.3, 2);

-- Table Vehicule 
INSERT INTO Vehicule (idVehicule, idTournee) VALUES 
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7);

-- Table Provenir 
INSERT INTO Provenir (idLivraisonE, idTournee) VALUES 
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(1, 7);

-- Table Livraison_Sortante 
INSERT INTO Livraison_Sortante (idLivraisonS, dateLivraison, poids, idTournee) VALUES 
(1, '2026-03-01', 12, 1),
(2, '2026-03-01', 5, 1),
(3, '2026-03-02', 45, 2),
(4, '2026-03-02', 8, 3),
(5, '2026-03-03', 110, 4),
(6, '2026-03-04', 55, 5),
(7, '2026-03-05', 15, 6),
(8, '2026-03-06', 22, 7);

-- Table Type_Vehicule 
INSERT INTO Type_Vehicule (idVehicule, categorie, idCO2) VALUES 
(1, 'Vélo-Cargo', 1),
(2, 'Triporteur', 2),
(3, 'UtilitaireElectrique', 3),
(4, 'UtilitaireElectrique', 6),
(5, 'Vélo-Cargo', 4),
(6, 'Triporteur', 5),
(7, 'Triporteur', 5);

-- Table Livrer
INSERT INTO Livrer (idLivraisonS, idClient) VALUES 
(1, 1),
(2, 5),
(3, 2),
(4, 6),
(5, 3),
(6, 4),
(7, 1),
(8, 5);