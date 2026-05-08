-- phpMyAdmin SQL Dump

-- version 4.7.0

-- https://www.phpmyadmin.net/

--

-- Hôte : 127.0.0.1

-- Généré le :  mer. 04 mars 2026 à 15:31

-- Version du serveur :  5.7.17

-- Version de PHP :  5.6.30



SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";

SET AUTOCOMMIT = 0;

START TRANSACTION;

SET time_zone = "+00:00";





/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;

/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;

/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;

/*!40101 SET NAMES utf8mb4 */;



--

-- Base de données :  `sae`

--



-- --------------------------------------------------------



--

-- Structure de la table `client`

--



CREATE TABLE `client` (

  `idClient` int(11) NOT NULL,

  `rueClient` char(40) DEFAULT NULL,

  `cpClient` int(11) DEFAULT NULL,

  `villeClient` char(20) DEFAULT NULL,

  `nom` varchar(40) DEFAULT NULL

) ENGINE=InnoDB DEFAULT CHARSET=latin1;



--

-- Déchargement des données de la table `client`

--



INSERT INTO `client` (`idClient`, `rueClient`, `cpClient`, `villeClient`, `nom`) VALUES

(1, 'Rue des Lilas', 75011, 'Paris', 'Clouard & fils'),

(2, 'Avenue Verte', 75013, 'Paris', 'Transport Gargaud Christophe'),

(3, 'Rue du Faubourg', 33000, 'Bordeaux', 'Transport BEAU'),

(4, 'Place de la Liberté', 69002, 'Lyon', 'Hervouin');



-- --------------------------------------------------------



--

-- Structure de la table `co2`

--



CREATE TABLE `co2` (

  `idCO2` int(11) NOT NULL,

  `annee` date DEFAULT NULL,

  `qteCO2_g_km_` decimal(5,2) DEFAULT NULL

) ENGINE=InnoDB DEFAULT CHARSET=latin1;



--

-- Déchargement des données de la table `co2`

--



INSERT INTO `co2` (`idCO2`, `annee`, `qteCO2_g_km_`) VALUES

(1, '2025-01-01', '4.00'),

(2, '2025-01-01', '9.00'),

(3, '2025-01-01', '21.00'),

(4, '2026-01-01', '3.00'),

(5, '2026-01-01', '7.00'),

(6, '2026-01-01', '18.00');



-- --------------------------------------------------------



--

-- Structure de la table `livraison_entrante`

--



CREATE TABLE `livraison_entrante` (

  `idLivraisonE` int(11) NOT NULL,

  `dateReception` date DEFAULT NULL,

  `nbColis` int(11) DEFAULT NULL,

  `idPartenaire` int(11) NOT NULL

) ENGINE=InnoDB DEFAULT CHARSET=latin1;



--

-- Déchargement des données de la table `livraison_entrante`

--



INSERT INTO `livraison_entrante` (`idLivraisonE`, `dateReception`, `nbColis`, `idPartenaire`) VALUES

(1, '2026-01-31', 120, 1),

(2, '2026-01-31', 75, 2),

(3, '2026-02-01', 95, 3),

(4, '2026-03-03', 80, 4);



-- --------------------------------------------------------



--

-- Structure de la table `livraison_sortante`

--



CREATE TABLE `livraison_sortante` (

  `idLivraisonS` int(11) NOT NULL,

  `dateLivraison` date DEFAULT NULL,

  `poids` int(11) DEFAULT NULL,

  `idTournee` int(11) NOT NULL

) ENGINE=InnoDB DEFAULT CHARSET=latin1;



--

-- Déchargement des données de la table `livraison_sortante`

--



INSERT INTO `livraison_sortante` (`idLivraisonS`, `dateLivraison`, `poids`, `idTournee`) VALUES

(1, '2026-02-01', 12, 1),

(2, '2026-02-01', 4, 1),

(3, '2026-02-01', 18, 2),

(4, '2026-02-02', 25, 3);



-- --------------------------------------------------------



--

-- Structure de la table `livrer`

--



CREATE TABLE `livrer` (

  `idLivraisonS` int(11) NOT NULL,

  `idClient` int(11) NOT NULL

) ENGINE=InnoDB DEFAULT CHARSET=latin1;



--

-- Déchargement des données de la table `livrer`

--



INSERT INTO `livrer` (`idLivraisonS`, `idClient`) VALUES

(1, 1),

(2, 2),

(4, 3),

(3, 4);



-- --------------------------------------------------------



--

-- Structure de la table `livreur`

--



CREATE TABLE `livreur` (

  `idLivreur` int(11) NOT NULL,

  `nom` char(20) DEFAULT NULL,

  `prenom` char(20) DEFAULT NULL,

  `dateEmbauche` date DEFAULT NULL

) ENGINE=InnoDB DEFAULT CHARSET=latin1;



--

-- Déchargement des données de la table `livreur`

--



INSERT INTO `livreur` (`idLivreur`, `nom`, `prenom`, `dateEmbauche`) VALUES

(1, 'Bernard', 'Sophie', '2023-04-10'),

(2, 'Leclerc', 'Thomas', '2024-01-12'),

(3, 'Nguyen', 'Laura', '2022-09-05');



-- --------------------------------------------------------



--

-- Structure de la table `partenaire`

--



CREATE TABLE `partenaire` (

  `idPartenaire` int(11) NOT NULL,

  `nomPartenaire` char(40) DEFAULT NULL,

  `ruePartenaire` char(40) DEFAULT NULL,

  `cpPartenaire` int(11) DEFAULT NULL,

  `villePartenaire` char(20) DEFAULT NULL

) ENGINE=InnoDB DEFAULT CHARSET=latin1;



--

-- Déchargement des données de la table `partenaire`

--



INSERT INTO `partenaire` (`idPartenaire`, `nomPartenaire`, `ruePartenaire`, `cpPartenaire`, `villePartenaire`) VALUES

(4, 'GeoPost Hub Paris', 'Rue des Entrepôts', 75019, 'Paris'),

(5, 'ChronoStock Lyon', 'Avenue Industrielle', 69008, 'Lyon'),

(6, 'EcoWarehouse Bordeaux', 'Rue du Port Sec', 33000, 'Bordeaux');



-- --------------------------------------------------------



--

-- Structure de la table `provenir`

--



CREATE TABLE `provenir` (

  `idTournee` int(11) NOT NULL,

  `idLivraisonE` int(11) NOT NULL

) ENGINE=InnoDB DEFAULT CHARSET=latin1;



--

-- Déchargement des données de la table `provenir`

--



INSERT INTO `provenir` (`idTournee`, `idLivraisonE`) VALUES

(1, 1),

(2, 2),

(3, 3);



-- --------------------------------------------------------



--

-- Structure de la table `tournee`

--



CREATE TABLE `tournee` (

  `idTournee` int(11) NOT NULL,

  `dateTournee` datetime DEFAULT NULL,

  `distanceEstimee_km_` decimal(5,2) DEFAULT NULL,

  `idLivreur` int(11) NOT NULL

) ENGINE=InnoDB DEFAULT CHARSET=latin1;



--

-- Déchargement des données de la table `tournee`

--



INSERT INTO `tournee` (`idTournee`, `dateTournee`, `distanceEstimee_km_`, `idLivreur`) VALUES

(1, '2026-02-01 08:00:00', '14.20', 1),

(2, '2026-02-01 13:30:00', '9.80', 2),

(3, '2026-02-02 09:15:00', '7.40', 3);



-- --------------------------------------------------------



--

-- Structure de la table `type_vehicule`

--



CREATE TABLE `type_vehicule` (

  `idTypev` int(11) NOT NULL,

  `categorie` char(20) DEFAULT NULL,

  `autonomie_km_` int(11) DEFAULT NULL,

  `nbVehicule` int(11) DEFAULT NULL,

  `idCO2` int(11) NOT NULL,

  `idVehicule` int(11) NOT NULL

) ENGINE=InnoDB DEFAULT CHARSET=latin1;



--

-- Déchargement des données de la table `type_vehicule`

--



INSERT INTO `type_vehicule` (`idTypev`, `categorie`, `autonomie_km_`, `nbVehicule`, `idCO2`, `idVehicule`) VALUES

(1, 'Vélo cargo', 60, 12, 4, 1),

(2, 'Triporteur', 45, 6, 5, 2),

(3, 'Utilitaire', 220, 3, 6, 3);



-- --------------------------------------------------------



--

-- Structure de la table `vehicule`

--



CREATE TABLE `vehicule` (

  `idVehicule` int(11) NOT NULL,

  `autonomie_km_` int(11) DEFAULT NULL,

  `capacite_kg_` int(11) DEFAULT NULL,

  `idTournee` int(11) NOT NULL

) ENGINE=InnoDB DEFAULT CHARSET=latin1;



--

-- Déchargement des données de la table `vehicule`

--



INSERT INTO `vehicule` (`idVehicule`, `autonomie_km_`, `capacite_kg_`, `idTournee`) VALUES

(1, 60, 80, 1),

(2, 45, 60, 2),

(3, 220, 450, 3);



--

-- Index pour les tables déchargées

--



--

-- Index pour la table `client`

--

ALTER TABLE `client`

  ADD PRIMARY KEY (`idClient`);



--

-- Index pour la table `co2`

--

ALTER TABLE `co2`

  ADD PRIMARY KEY (`idCO2`);



--

-- Index pour la table `livraison_entrante`

--

ALTER TABLE `livraison_entrante`

  ADD PRIMARY KEY (`idLivraisonE`),

  ADD KEY `idPartenaire` (`idPartenaire`);



--

-- Index pour la table `livraison_sortante`

--

ALTER TABLE `livraison_sortante`

  ADD PRIMARY KEY (`idLivraisonS`),

  ADD KEY `idTournee` (`idTournee`) ;



--

-- Index pour la table `livrer`

--

ALTER TABLE `livrer`

  ADD PRIMARY KEY (`idLivraisonS`,`idClient`),

  ADD KEY `idClient` (`idClient`);



--

-- Index pour la table `livreur`

--

ALTER TABLE `livreur`

  ADD PRIMARY KEY (`idLivreur`);



--

-- Index pour la table `partenaire`

--

ALTER TABLE `partenaire`

  ADD PRIMARY KEY (`idPartenaire`);



--

-- Index pour la table `provenir`

--

ALTER TABLE `provenir`

  ADD PRIMARY KEY (`idTournee`,`idLivraisonE`),

  ADD KEY `idLivraisonE` (`idLivraisonE`);



--

-- Index pour la table `tournee`

--

ALTER TABLE `tournee`

  ADD PRIMARY KEY (`idTournee`),

  ADD KEY `idLivreur` (`idLivreur`);



--

-- Index pour la table `type_vehicule`

--

ALTER TABLE `type_vehicule`

  ADD PRIMARY KEY (`idTypev`),

  ADD KEY `idCO2` (`idCO2`),

  ADD KEY `idVehicule` (`idVehicule`);



--

-- Index pour la table `vehicule`

--

ALTER TABLE `vehicule`

  ADD PRIMARY KEY (`idVehicule`),

  ADD KEY `idTournee` (`idTournee`);



--

-- AUTO_INCREMENT pour les tables déchargées

--



--

-- AUTO_INCREMENT pour la table `client`

--

ALTER TABLE `client`

  MODIFY `idClient` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--

-- AUTO_INCREMENT pour la table `co2`

--

ALTER TABLE `co2`

  MODIFY `idCO2` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--

-- AUTO_INCREMENT pour la table `livraison_entrante`

--

ALTER TABLE `livraison_entrante`

  MODIFY `idLivraisonE` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--

-- AUTO_INCREMENT pour la table `livraison_sortante`

--

ALTER TABLE `livraison_sortante`

  MODIFY `idLivraisonS` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--

-- AUTO_INCREMENT pour la table `livrer`

--

ALTER TABLE `livrer`

  MODIFY `idLivraisonS` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--

-- AUTO_INCREMENT pour la table `livreur`

--

ALTER TABLE `livreur`

  MODIFY `idLivreur` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--

-- AUTO_INCREMENT pour la table `partenaire`

--

ALTER TABLE `partenaire`

  MODIFY `idPartenaire` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--

-- AUTO_INCREMENT pour la table `provenir`

--

ALTER TABLE `provenir`

  MODIFY `idTournee` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--

-- AUTO_INCREMENT pour la table `tournee`

--

ALTER TABLE `tournee`

  MODIFY `idTournee` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--

-- AUTO_INCREMENT pour la table `type_vehicule`

--

ALTER TABLE `type_vehicule`

  MODIFY `idTypev` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--

-- AUTO_INCREMENT pour la table `vehicule`

--

ALTER TABLE `vehicule`

  MODIFY `idVehicule` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--

-- Contraintes pour les tables déchargées

--



--

-- Contraintes pour la table `livraison_entrante`

--

ALTER TABLE `livraison_entrante`

  ADD CONSTRAINT `livraison_entrante_ibfk_1` FOREIGN KEY (`idPartenaire`) REFERENCES `partenaire` (`idPartenaire`);



--

-- Contraintes pour la table `livraison_sortante`

--

ALTER TABLE `livraison_sortante`

  ADD CONSTRAINT `livraison_sortante_ibfk_1` FOREIGN KEY (`idTournee`) REFERENCES `tournee` (`idTournee`);



--

-- Contraintes pour la table `livrer`

--

ALTER TABLE `livrer`

  ADD CONSTRAINT `livrer_ibfk_1` FOREIGN KEY (`idLivraisonS`) REFERENCES `livraison_sortante` (`idLivraisonS`) ON DELETE CASCADE,

  ADD CONSTRAINT `livrer_ibfk_2` FOREIGN KEY (`idClient`) REFERENCES `client` (`idClient`);



--

-- Contraintes pour la table `provenir`

--

ALTER TABLE `provenir`

  ADD CONSTRAINT `provenir_ibfk_1` FOREIGN KEY (`idTournee`) REFERENCES `tournee` (`idTournee`),

  ADD CONSTRAINT `provenir_ibfk_2` FOREIGN KEY (`idLivraisonE`) REFERENCES `livraison_entrante` (`idLivraisonE`);



--

-- Contraintes pour la table `tournee`

--

ALTER TABLE `tournee`

  ADD CONSTRAINT `tournee_ibfk_1` FOREIGN KEY (`idLivreur`) REFERENCES `livreur` (`idLivreur`);



--

-- Contraintes pour la table `type_vehicule`

--

ALTER TABLE `type_vehicule`

  ADD CONSTRAINT `type_vehicule_ibfk_1` FOREIGN KEY (`idCO2`) REFERENCES `co2` (`idCO2`),

  ADD CONSTRAINT `type_vehicule_ibfk_2` FOREIGN KEY (`idVehicule`) REFERENCES `vehicule` (`idVehicule`);



--

-- Contraintes pour la table `vehicule`

--

ALTER TABLE `vehicule`

  ADD CONSTRAINT `vehicule_ibfk_1` FOREIGN KEY (`idTournee`) REFERENCES `tournee` (`idTournee`);

COMMIT;



/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;

/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;

/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;