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
(4, 'Place de la Liberté', 69002, 'Lyon', 'Hervouin'),
(5, 'Avenue des Champs', 75008, 'Paris', 'Boutique Mode S.A.'),
(6, 'Rue Sainte-Catherine', 33000, 'Bordeaux', 'Vins & Terroirs'),
(7, 'Boulevard de la République', 69001, 'Lyon', 'Tech Store Lyon'),
(8, 'Rue du Vieux Port', 13002, 'Marseille', 'Savonnerie Phocéenne'),
(9, 'Place du Capitole', 31000, 'Toulouse', 'Aero Composants'),
(10, 'Avenue Jean Médecin', 06000, 'Nice', 'Azur Souvenirs'),
(11, 'Rue de la Fonderie', 67000, 'Strasbourg', 'Alsace Gastronomie'),
(12, 'Boulevard Victor Hugo', 44000, 'Nantes', 'Atlantique Livres'),
(13, 'Rue de la Soif', 35000, 'Rennes', 'Cidrerie Bretonne'),
(14, 'Place de la Comédie', 34000, 'Montpellier', 'Soleil Distribution'),
(15, 'Rue Nationale', 59000, 'Lille', 'Flandres Textiles'),
(16, 'Avenue Foch', 76600, 'Le Havre', 'Import-Export Normandie'),
(17, 'Rue de la Paix', 75002, 'Paris', 'Bijouterie Diamant'),
(18, 'Boulevard Carnot', 06400, 'Cannes', 'Cannes Cinéma Props'),
(19, 'Place Bellecour', 69002, 'Lyon', 'Bouchon Lyonnais'),
(20, 'Rue des Martyrs', 75009, 'Paris', 'Epicerie Fine Parisienne');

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
(4, '2026-03-03', 80, 4),
(5, '2026-03-05', 150, 7),
(6, '2026-03-06', 85, 8),
(7, '2026-03-06', 210, 9),
(8, '2026-03-07', 45, 10),
(9, '2026-03-07', 110, 11),
(10, '2026-03-08', 60, 4),
(11, '2026-03-08', 135, 5),
(12, '2026-03-09', 90, 6),
(13, '2026-03-10', 200, 7),
(14, '2026-03-10', 55, 8),
(15, '2026-03-11', 180, 1), 
(16, '2026-03-11', 250, 2),
(17, '2026-03-12', 140, 3), 
(18, '2026-03-12', 300, 4),
(19, '2026-03-13', 190, 5), 
(20, '2026-03-13', 210, 6),
(21, '2026-03-14', 160, 7), 
(22, '2026-03-14', 280, 8),
(23, '2026-03-15', 175, 9), 
(24, '2026-03-15', 220, 10),
(25, '2026-03-16', 150, 11);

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
(4, '2026-02-02', 25, 3),
(5, '2026-03-06', 5, 4),
(6, '2026-03-06', 15, 4),
(7, '2026-03-06', 8, 5),
(8, '2026-03-07', 45, 6),
(9, '2026-03-07', 12, 6),
(10, '2026-03-07', 3, 7),
(11, '2026-03-08', 22, 8),
(12, '2026-03-08', 30, 8),
(13, '2026-03-08', 10, 9),
(14, '2026-03-09', 55, 10),
(15, '2026-03-09', 14, 11),
(16, '2026-03-10', 80, 12),
(17, '2026-03-10', 25, 12),
(18, '2026-03-10', 7, 13),
(19, '2026-03-10', 9, 13),
(20, '2026-03-11', 12, 14), (21, '2026-03-11', 5, 14), (22, '2026-03-11', 8, 14), (23, '2026-03-11', 14, 14),
(24, '2026-03-11', 2, 15), (25, '2026-03-11', 7, 15), (26, '2026-03-11', 4, 15), (27, '2026-03-11', 9, 15),
(28, '2026-03-11', 45, 16), (29, '2026-03-11', 30, 16), (30, '2026-03-11', 50, 16), (31, '2026-03-11', 22, 16),
(32, '2026-03-11', 11, 17), (33, '2026-03-11', 6, 17), (34, '2026-03-11', 15, 17), (35, '2026-03-11', 3, 17),
(36, '2026-03-11', 8, 18), (37, '2026-03-11', 5, 18), (38, '2026-03-11', 4, 18), (39, '2026-03-11', 7, 18),
(40, '2026-03-11', 60, 19), (41, '2026-03-11', 40, 19), (42, '2026-03-11', 35, 19), (43, '2026-03-11', 55, 19),
(44, '2026-03-12', 10, 20), (45, '2026-03-12', 13, 20), (46, '2026-03-12', 9, 20), (47, '2026-03-12', 12, 20),
(48, '2026-03-12', 3, 21), (49, '2026-03-12', 6, 21), (50, '2026-03-12', 2, 21), (51, '2026-03-12', 8, 21),
(52, '2026-03-12', 48, 22), (53, '2026-03-12', 25, 22), (54, '2026-03-12', 32, 22), (55, '2026-03-12', 41, 22),
(56, '2026-03-12', 14, 23), (57, '2026-03-12', 7, 23), (58, '2026-03-12', 11, 23), (59, '2026-03-12', 5, 23),
(60, '2026-03-12', 4, 24), (61, '2026-03-12', 9, 24), (62, '2026-03-12', 3, 24), (63, '2026-03-12', 8, 24),
(64, '2026-03-12', 55, 25), (65, '2026-03-12', 38, 25), (66, '2026-03-12', 42, 25), (67, '2026-03-12', 29, 25),
(68, '2026-03-13', 15, 26), (69, '2026-03-13', 8, 26), (70, '2026-03-13', 12, 26), (71, '2026-03-13', 6, 26),
(72, '2026-03-13', 5, 27), (73, '2026-03-13', 2, 27), (74, '2026-03-13', 7, 27), (75, '2026-03-13', 4, 27),
(76, '2026-03-13', 65, 28), (77, '2026-03-13', 45, 28), (78, '2026-03-13', 30, 28), (79, '2026-03-13', 50, 28),
(80, '2026-03-13', 13, 29), (81, '2026-03-13', 9, 29), (82, '2026-03-13', 11, 29), (83, '2026-03-13', 7, 29),
(84, '2026-03-13', 6, 30), (85, '2026-03-13', 3, 30), (86, '2026-03-13', 8, 30), (87, '2026-03-13', 5, 30),
(88, '2026-03-13', 40, 31), (89, '2026-03-13', 28, 31), (90, '2026-03-13', 35, 31), (91, '2026-03-13', 42, 31),
(92, '2026-03-14', 12, 32), (93, '2026-03-14', 14, 32), (94, '2026-03-14', 8, 32), (95, '2026-03-14', 10, 32),
(96, '2026-03-14', 4, 33), (97, '2026-03-14', 7, 33), (98, '2026-03-14', 2, 33), (99, '2026-03-14', 5, 33),
(100, '2026-03-14', 52, 34), (101, '2026-03-14', 36, 34), (102, '2026-03-14', 44, 34), (103, '2026-03-14', 27, 34),
(104, '2026-03-14', 11, 35), (105, '2026-03-14', 6, 35), (106, '2026-03-14', 13, 35), (107, '2026-03-14', 9, 35),
(108, '2026-03-14', 3, 36), (109, '2026-03-14', 8, 36), (110, '2026-03-14', 5, 36), (111, '2026-03-14', 4, 36),
(112, '2026-03-14', 47, 37), (113, '2026-03-14', 31, 37), (114, '2026-03-14', 39, 37), (115, '2026-03-14', 55, 37),
(116, '2026-03-15', 14, 38), (117, '2026-03-15', 7, 38), (118, '2026-03-15', 12, 38), (119, '2026-03-15', 9, 38),
(120, '2026-03-15', 5, 39), (121, '2026-03-15', 2, 39), (122, '2026-03-15', 6, 39), (123, '2026-03-15', 4, 39),
(124, '2026-03-15', 58, 40), (125, '2026-03-15', 42, 40), (126, '2026-03-15', 34, 40), (127, '2026-03-15', 49, 40),
(128, '2026-03-15', 10, 41), (129, '2026-03-15', 15, 41), (130, '2026-03-15', 8, 41), (131, '2026-03-15', 11, 41),
(132, '2026-03-15', 7, 42), (133, '2026-03-15', 3, 42), (134, '2026-03-15', 9, 42), (135, '2026-03-15', 5, 42),
(136, '2026-03-15', 62, 43), (137, '2026-03-15', 37, 43), (138, '2026-03-15', 45, 43), (139, '2026-03-15', 51, 43),
(140, '2026-03-16', 13, 44), (141, '2026-03-16', 8, 44), (142, '2026-03-16', 11, 44), (143, '2026-03-16', 6, 44),
(144, '2026-03-16', 4, 45), (145, '2026-03-16', 7, 45), (146, '2026-03-16', 2, 45), (147, '2026-03-16', 5, 45),
(148, '2026-03-16', 50, 46), (149, '2026-03-16', 33, 46), (150, '2026-03-16', 41, 46), (151, '2026-03-16', 28, 46),
(152, '2026-03-16', 12, 47), (153, '2026-03-16', 9, 47), (154, '2026-03-16', 14, 47), (155, '2026-03-16', 7, 47),
(156, '2026-03-16', 5, 48), (157, '2026-03-16', 8, 48), (158, '2026-03-16', 3, 48), (159, '2026-03-16', 6, 48),
(160, '2026-03-16', 46, 49), (161, '2026-03-16', 39, 49), (162, '2026-03-16', 54, 49), (163, '2026-03-16', 30, 49),
(164, '2026-03-17', 15, 50), (165, '2026-03-17', 10, 50), (166, '2026-03-17', 8, 50), (167, '2026-03-17', 12, 50),
(168, '2026-03-17', 6, 51), (169, '2026-03-17', 3, 51), (170, '2026-03-17', 7, 51), (171, '2026-03-17', 4, 51),
(172, '2026-03-17', 53, 52), (173, '2026-03-17', 29, 52), (174, '2026-03-17', 48, 52), (175, '2026-03-17', 36, 52),
(176, '2026-03-17', 11, 53), (177, '2026-03-17', 7, 53), (178, '2026-03-17', 13, 53), (179, '2026-03-17', 9, 53),
(180, '2026-03-17', 4, 54), (181, '2026-03-17', 8, 54), (182, '2026-03-17', 2, 54), (183, '2026-03-17', 5, 54),
(184, '2026-03-17', 57, 55), (185, '2026-03-17', 41, 55), (186, '2026-03-17', 33, 55), (187, '2026-03-17', 46, 55),
(188, '2026-03-18', 14, 56), (189, '2026-03-18', 9, 56), (190, '2026-03-18', 12, 56), (191, '2026-03-18', 7, 56),
(192, '2026-03-18', 5, 57), (193, '2026-03-18', 2, 57), (194, '2026-03-18', 6, 57), (195, '2026-03-18', 3, 57),
(196, '2026-03-18', 61, 58), (197, '2026-03-18', 38, 58), (198, '2026-03-18', 47, 58), (199, '2026-03-18', 52, 58),
(200, '2026-03-18', 10, 59);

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
(1, 1), (2, 2), (4, 3), (3, 4),
(5, 5), (6, 17), (7, 20), (8, 6), (9, 3), (10, 7), (11, 8), (12, 14), (13, 9), (14, 10),
(15, 11), (16, 12), (17, 13), (18, 15), (19, 16),
(20, 1), (21, 2), (22, 3), (23, 4), (24, 5), (25, 6), (26, 7), (27, 8), (28, 9), (29, 10),
(30, 11), (31, 12), (32, 13), (33, 14), (34, 15), (35, 16), (36, 17), (37, 18), (38, 19), (39, 20),
(40, 1), (41, 2), (42, 3), (43, 4), (44, 5), (45, 6), (46, 7), (47, 8), (48, 9), (49, 10),
(50, 11), (51, 12), (52, 13), (53, 14), (54, 15), (55, 16), (56, 17), (57, 18), (58, 19), (59, 20),
(60, 1), (61, 2), (62, 3), (63, 4), (64, 5), (65, 6), (66, 7), (67, 8), (68, 9), (69, 10),
(70, 11), (71, 12), (72, 13), (73, 14), (74, 15), (75, 16), (76, 17), (77, 18), (78, 19), (79, 20),
(80, 1), (81, 2), (82, 3), (83, 4), (84, 5), (85, 6), (86, 7), (87, 8), (88, 9), (89, 10),
(90, 11), (91, 12), (92, 13), (93, 14), (94, 15), (95, 16), (96, 17), (97, 18), (98, 19), (99, 20),
(100, 1), (101, 2), (102, 3), (103, 4), (104, 5), (105, 6), (106, 7), (107, 8), (108, 9), (109, 10),
(110, 11), (111, 12), (112, 13), (113, 14), (114, 15), (115, 16), (116, 17), (117, 18), (118, 19), (119, 20),
(120, 1), (121, 2), (122, 3), (123, 4), (124, 5), (125, 6), (126, 7), (127, 8), (128, 9), (129, 10),
(130, 11), (131, 12), (132, 13), (133, 14), (134, 15), (135, 16), (136, 17), (137, 18), (138, 19), (139, 20),
(140, 1), (141, 2), (142, 3), (143, 4), (144, 5), (145, 6), (146, 7), (147, 8), (148, 9), (149, 10),
(150, 11), (151, 12), (152, 13), (153, 14), (154, 15), (155, 16), (156, 17), (157, 18), (158, 19), (159, 20),
(160, 1), (161, 2), (162, 3), (163, 4), (164, 5), (165, 6), (166, 7), (167, 8), (168, 9), (169, 10),
(170, 11), (171, 12), (172, 13), (173, 14), (174, 15), (175, 16), (176, 17), (177, 18), (178, 19), (179, 20),
(180, 1), (181, 2), (182, 3), (183, 4), (184, 5), (185, 6), (186, 7), (187, 8), (188, 9), (189, 10),
(190, 11), (191, 12), (192, 13), (193, 14), (194, 15), (195, 16), (196, 17), (197, 18), (198, 19), (199, 20),
(200, 1);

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
(3, 'Nguyen', 'Laura', '2022-09-05'),
(4, 'Dubois', 'Jean', '2023-11-01'),
(5, 'Martin', 'Alice', '2024-02-15'),
(6, 'Garcia', 'Lucas', '2022-06-20'),
(7, 'Roux', 'Emma', '2024-03-01'),
(8, 'Petit', 'Hugo', '2021-12-10'),
(9, 'Morel', 'Chloe', '2023-08-25'),
(10, 'Laurent', 'Maxime', '2024-01-05');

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
(1, 'Relais Colis Centre', 'Rue de la Gare', 75001, 'Paris'),
(2, 'Pickup Station Sud', 'Avenue Jean Jaurès', 69007, 'Lyon'),
(3, 'Amazon Hub Ouest', 'Boulevard de Bretagne', 44000, 'Nantes'),
(4, 'GeoPost Hub Paris', 'Rue des Entrepôts', 75019, 'Paris'),
(5, 'ChronoStock Lyon', 'Avenue Industrielle', 69008, 'Lyon'),
(6, 'EcoWarehouse Bordeaux', 'Rue du Port Sec', 33000, 'Bordeaux'),
(7, 'Mondial Relay Hub Nord', 'ZI de Lesquin', 59810, 'Lesquin'),
(8, 'Colissimo Centre', 'Rue de la Logistique', 45000, 'Orléans'),
(9, 'DHL Express Sud', 'Avenue de l\'Aéroport', 13700, 'Marignane'),
(10, 'UPS France Est', 'Parc d\'Activités', 67400, 'Illkirch'),
(11, 'FedEx Ouest', 'Zone Aéroportuaire', 44860, 'Bouguenais');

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
(1, 1), (2, 2), (3, 3), (4, 5), (5, 6), (6, 7), (7, 8), (8, 9), (9, 10), (10, 11), (11, 12), (12, 13), (13, 14),
(14, 15), (15, 15), (16, 15), (17, 16), (18, 16), (19, 16),
(20, 17), (21, 17), (22, 17), (23, 18), (24, 18), (25, 18),
(26, 19), (27, 19), (28, 19), (29, 20), (30, 20), (31, 20),
(32, 21), (33, 21), (34, 21), (35, 22), (36, 22), (37, 22),
(38, 23), (39, 23), (40, 23), (41, 24), (42, 24), (43, 24),
(44, 25), (45, 25), (46, 25), (47, 25), (48, 25), (49, 25),
(50, 15), (51, 16), (52, 17), (53, 18), (54, 19), (55, 20),
(56, 21), (57, 22), (58, 23), (59, 24), (60, 25);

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
(3, '2026-02-02 09:15:00', '7.40', 3),
(4, '2026-03-06 08:30:00', '15.50', 4),
(5, '2026-03-06 09:00:00', '12.00', 5),
(6, '2026-03-07 07:45:00', '25.30', 6),
(7, '2026-03-07 14:00:00', '8.20', 7),
(8, '2026-03-08 08:15:00', '18.40', 8),
(9, '2026-03-08 10:30:00', '5.60', 9),
(10, '2026-03-09 09:00:00', '22.10', 10),
(11, '2026-03-09 13:00:00', '11.80', 1),
(12, '2026-03-10 08:00:00', '30.50', 2),
(13, '2026-03-10 15:30:00', '9.10', 3),
(14, '2026-03-11 08:00:00', '12.50', 1), (15, '2026-03-11 09:30:00', '8.40', 2),
(16, '2026-03-11 10:15:00', '21.00', 3), (17, '2026-03-11 13:00:00', '14.20', 4),
(18, '2026-03-11 14:45:00', '9.60', 5),  (19, '2026-03-11 16:00:00', '18.10', 6),
(20, '2026-03-12 08:30:00', '11.30', 7), (21, '2026-03-12 09:45:00', '7.90', 8),
(22, '2026-03-12 11:00:00', '25.40', 9), (23, '2026-03-12 13:30:00', '13.80', 10),
(24, '2026-03-12 15:15:00', '10.20', 1), (25, '2026-03-12 16:30:00', '19.50', 2),
(26, '2026-03-13 08:15:00', '14.70', 3), (27, '2026-03-13 09:00:00', '6.50', 4),
(28, '2026-03-13 10:30:00', '22.80', 5), (29, '2026-03-13 14:00:00', '15.10', 6),
(30, '2026-03-13 15:45:00', '8.90', 7),  (31, '2026-03-13 16:15:00', '17.30', 8),
(32, '2026-03-14 08:00:00', '12.90', 9), (33, '2026-03-14 09:15:00', '9.10', 10),
(34, '2026-03-14 10:45:00', '20.20', 1), (35, '2026-03-14 13:15:00', '16.40', 2),
(36, '2026-03-14 14:30:00', '7.80', 3),  (37, '2026-03-14 15:00:00', '18.60', 4),
(38, '2026-03-15 08:45:00', '13.20', 5), (39, '2026-03-15 09:30:00', '8.50', 6),
(40, '2026-03-15 11:15:00', '24.10', 7), (41, '2026-03-15 13:45:00', '14.90', 8),
(42, '2026-03-15 15:00:00', '10.00', 9), (43, '2026-03-15 16:30:00', '21.50', 10),
(44, '2026-03-16 08:15:00', '11.80', 1), (45, '2026-03-16 09:00:00', '7.40', 2),
(46, '2026-03-16 10:30:00', '23.30', 3), (47, '2026-03-16 13:00:00', '15.60', 4),
(48, '2026-03-16 14:15:00', '9.20', 5),  (49, '2026-03-16 15:45:00', '19.80', 6),
(50, '2026-03-17 08:30:00', '12.10', 7), (51, '2026-03-17 09:45:00', '8.70', 8),
(52, '2026-03-17 11:00:00', '22.40', 9), (53, '2026-03-17 13:30:00', '14.50', 10),
(54, '2026-03-17 14:45:00', '10.50', 1), (55, '2026-03-17 16:00:00', '20.90', 2),
(56, '2026-03-18 08:00:00', '13.60', 3), (57, '2026-03-18 09:15:00', '7.20', 4),
(58, '2026-03-18 10:45:00', '24.80', 5), (59, '2026-03-18 13:15:00', '16.00', 6),
(60, '2026-03-18 14:30:00', '8.10', 7);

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
(3, 'Utilitaire', 220, 3, 6, 3),
(4, 'Vélo cargo', 60, 12, 4, 4),
(5, 'Triporteur', 45, 6, 5, 5),
(6, 'Utilitaire', 220, 3, 6, 6),
(7, 'Vélo cargo', 60, 12, 4, 7),
(8, 'Triporteur', 45, 6, 5, 8),
(9, 'Utilitaire', 220, 3, 6, 9),
(10, 'Vélo cargo', 60, 12, 4, 10),
(11, 'Triporteur', 45, 6, 5, 11),
(12, 'Utilitaire', 220, 3, 6, 12),
(13, 'Vélo cargo', 60, 12, 4, 13),
(14, 'Vélo cargo', 60, 12, 4, 14), (15, 'Triporteur', 45, 6, 5, 15), (16, 'Utilitaire', 220, 3, 6, 16),
(17, 'Vélo cargo', 60, 12, 4, 17), (18, 'Triporteur', 45, 6, 5, 18), (19, 'Utilitaire', 220, 3, 6, 19),
(20, 'Vélo cargo', 60, 12, 4, 20), (21, 'Triporteur', 45, 6, 5, 21), (22, 'Utilitaire', 220, 3, 6, 22),
(23, 'Vélo cargo', 60, 12, 4, 23), (24, 'Triporteur', 45, 6, 5, 24), (25, 'Utilitaire', 220, 3, 6, 25),
(26, 'Vélo cargo', 60, 12, 4, 26), (27, 'Triporteur', 45, 6, 5, 27), (28, 'Utilitaire', 220, 3, 6, 28),
(29, 'Vélo cargo', 60, 12, 4, 29), (30, 'Triporteur', 45, 6, 5, 30), (31, 'Utilitaire', 220, 3, 6, 31),
(32, 'Vélo cargo', 60, 12, 4, 32), (33, 'Triporteur', 45, 6, 5, 33), (34, 'Utilitaire', 220, 3, 6, 34),
(35, 'Vélo cargo', 60, 12, 4, 35), (36, 'Triporteur', 45, 6, 5, 36), (37, 'Utilitaire', 220, 3, 6, 37),
(38, 'Vélo cargo', 60, 12, 4, 38), (39, 'Triporteur', 45, 6, 5, 39), (40, 'Utilitaire', 220, 3, 6, 40),
(41, 'Vélo cargo', 60, 12, 4, 41), (42, 'Triporteur', 45, 6, 5, 42), (43, 'Utilitaire', 220, 3, 6, 43),
(44, 'Vélo cargo', 60, 12, 4, 44), (45, 'Triporteur', 45, 6, 5, 45), (46, 'Utilitaire', 220, 3, 6, 46),
(47, 'Vélo cargo', 60, 12, 4, 47), (48, 'Triporteur', 45, 6, 5, 48), (49, 'Utilitaire', 220, 3, 6, 49),
(50, 'Vélo cargo', 60, 12, 4, 50), (51, 'Triporteur', 45, 6, 5, 51), (52, 'Utilitaire', 220, 3, 6, 52),
(53, 'Vélo cargo', 60, 12, 4, 53), (54, 'Triporteur', 45, 6, 5, 54), (55, 'Utilitaire', 220, 3, 6, 55),
(56, 'Vélo cargo', 60, 12, 4, 56), (57, 'Triporteur', 45, 6, 5, 57), (58, 'Utilitaire', 220, 3, 6, 58),
(59, 'Vélo cargo', 60, 12, 4, 59), (60, 'Triporteur', 45, 6, 5, 60);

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
(3, 220, 450, 3),
(4, 60, 80, 4),
(5, 45, 60, 5),
(6, 220, 450, 6),
(7, 60, 80, 7),
(8, 45, 60, 8),
(9, 220, 450, 9),
(10, 60, 80, 10),
(11, 45, 60, 11),
(12, 220, 450, 12),
(13, 60, 80, 13),
(14, 60, 80, 14), (15, 45, 60, 15), (16, 220, 450, 16),
(17, 60, 80, 17), (18, 45, 60, 18), (19, 220, 450, 19),
(20, 60, 80, 20), (21, 45, 60, 21), (22, 220, 450, 22),
(23, 60, 80, 23), (24, 45, 60, 24), (25, 220, 450, 25),
(26, 60, 80, 26), (27, 45, 60, 27), (28, 220, 450, 28),
(29, 60, 80, 29), (30, 45, 60, 30), (31, 220, 450, 31),
(32, 60, 80, 32), (33, 45, 60, 33), (34, 220, 450, 34),
(35, 60, 80, 35), (36, 45, 60, 36), (37, 220, 450, 37),
(38, 60, 80, 38), (39, 45, 60, 39), (40, 220, 450, 40),
(41, 60, 80, 41), (42, 45, 60, 42), (43, 220, 450, 43),
(44, 60, 80, 44), (45, 45, 60, 45), (46, 220, 450, 46),
(47, 60, 80, 47), (48, 45, 60, 48), (49, 220, 450, 49),
(50, 60, 80, 50), (51, 45, 60, 51), (52, 220, 450, 52),
(53, 60, 80, 53), (54, 45, 60, 54), (55, 220, 450, 55),
(56, 60, 80, 56), (57, 45, 60, 57), (58, 220, 450, 58),
(59, 60, 80, 59), (60, 45, 60, 60);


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