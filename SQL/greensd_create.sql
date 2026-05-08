CREATE TABLE Partenaire(
   idPartenaire int auto_increment,
   nomPartenaire CHAR(40),
   ruePartenaire CHAR(40),
   cpPartenaire INT,
   villePartenaire CHAR(30),
   PRIMARY KEY(idPartenaire)
)engine = innodb;

CREATE TABLE CO2(
   idCO2 int auto_increment,
   annee DATE,
   qteCO2_g_km DECIMAL(5,2),
   PRIMARY KEY(idCO2)
)engine = innodb;

CREATE TABLE Livreur(
   idLivreur int auto_increment,
   nom CHAR(40),
   prenom CHAR(20),
   dateEmbauche DATE,
   PRIMARY KEY(idLivreur)
)engine = innodb;

CREATE TABLE Tournee(
   idTournee int auto_increment,
   dateTournee DATETIME,
   distanceEstimee_km_ DECIMAL(3,2),
   idLivreur int NOT NULL,
   PRIMARY KEY(idTournee), 
   FOREIGN KEY(idLivreur) REFERENCES Livreur(idLivreur)
)engine = innodb;

CREATE TABLE Livraison_Entrante(
   idLivraisonE int auto_increment,
   dateReception DATE,
   nbColis INT,
   idPartenaire int NOT NULL,
   PRIMARY KEY(idLivraisonE),
   FOREIGN KEY(idPartenaire) REFERENCES Partenaire(idPartenaire)
)engine = innodb;

CREATE TABLE Client(
   idClient int auto_increment,
   rueClient CHAR(40),
   cpClient INT,
   villeClient CHAR(30),
   nom char(30),
   PRIMARY KEY(idClient)
)engine = innodb;

CREATE TABLE Vehicule(
   idVehicule int auto_increment,
   autonomie_km_ INT,
   capacite_kg_ INT,
   idTournee int NOT NULL,
   PRIMARY KEY(idVehicule),
   FOREIGN KEY(idTournee) REFERENCES Tournee(idTournee)
)engine = innodb;

CREATE TABLE Livraison_Sortante(
   idLivraisonS int auto_increment,
   dateLivraison DATE,
   poids INT,
   idTournee int NOT NULL,
   PRIMARY KEY(idLivraisonS),
   FOREIGN KEY(idTournee) REFERENCES Tournee(idTournee) 
)engine = innodb;

CREATE TABLE type_Vehicule(
idTypev int auto_increment,
categorie CHAR(20),
autonomie_km_ INT,
nbVehicule INT,
idCO2 int NOT NULL,
idVehicule int NOT NULL,
PRIMARY KEY(idTypev),
FOREIGN KEY(idCO2) REFERENCES CO2(idCO2),
FOREIGN KEY(idVehicule) REFERENCES Vehicule(idVehicule)
)engine = innodb;

CREATE TABLE Provenir(
   idTournee int auto_increment,
   idLivraisonE int,
   PRIMARY KEY(idTournee, idLivraisonE),
   FOREIGN KEY(idTournee) REFERENCES Tournee(idTournee),
   FOREIGN KEY(idLivraisonE) REFERENCES Livraison_Entrante(idLivraisonE)
)engine = innodb;

CREATE TABLE Livrer(
   idLivraisonS int auto_increment,
   idClient int,
   PRIMARY KEY(idLivraisonS, idClient),
   FOREIGN KEY(idLivraisonS) REFERENCES Livraison_Sortante(idLivraisonS),
   FOREIGN KEY(idClient) REFERENCES Client(idClient)
   ON DELETE CASCADE
)engine = innodb;